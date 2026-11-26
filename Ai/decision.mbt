// ---- Decisions (effect/ai/Decision + DecisionModel.decide) ------------------------
// - **Overlay**: builder-values — the generated `Definition` / `DecideOptions` are opaque
// handles with no constructors; these build them from MoonBit values and decode the answers.

///|
/// One question a decision model answers about an input (upstream `Decision.Any` minus
/// `Locate`, which needs image fields).
#derive(Eq, Debug)
pub(all) enum Decision {
  /// Pick one label; `criteria` pairs each label with an optional description.
  Classify(instructions~ : String, criteria~ : Array[(String, String?)])
  /// Pick a level on an ordered scale (first = lowest).
  Rate(instructions~ : String, levels~ : Array[(String, String?)])
  /// Estimate the probability that a statement holds.
  Probability(
    instructions~ : String,
    when_true~ : String?,
    when_false~ : String?,
  )
}

///|
fn Decision::to_json(self : Decision, name : String) -> Json {
  let pairs = fn(xs : Array[(String, String?)]) -> Json {
    Json::array(
      xs.map(fn(p) {
        match p.1 {
          Some(d) => { "label": p.0, "description": d }
          None => { "label": p.0, "description": Json::null() }
        }
      }),
    )
  }
  match self {
    Classify(instructions~, criteria~) =>
      {
        "name": name,
        "kind": "classify",
        "instructions": instructions,
        "criteria": pairs(criteria),
      }
    Rate(instructions~, levels~) =>
      {
        "name": name,
        "kind": "rate",
        "instructions": instructions,
        "criteria": pairs(levels),
      }
    Probability(instructions~, when_true~, when_false~) => {
      let criteria : Json = match (when_true, when_false) {
        (Some(t), Some(f)) => { "true": t, "false": f }
        _ => Json::null()
      }
      {
        "name": name,
        "kind": "probability",
        "instructions": instructions,
        "criteria": criteria,
      }
    }
  }
}

///|
/// A set of named decisions over inputs of type `In` (upstream `Decision.Definition`).
#external
pub type DecisionSpec[In]

///|
/// One answer (upstream `Decision.Answer`). `probabilities` maps each label/level to its
/// probability when the provider reports them.
#derive(Eq, Debug)
pub(all) enum DecisionAnswer {
  Label(
    label~ : String,
    probabilities~ : Map[String, Double],
    confidence~ : Double?,
  )
  Rating(
    rating~ : Double,
    label~ : String,
    probabilities~ : Map[String, Double],
    confidence~ : Double?,
  )
  Chance(Double)
  /// Any other answer shape (e.g. `Locate`), as encoded JSON.
  Raw(Json)
}

///|
/// Answers keyed by decision name, plus the provider response id when reported.
#derive(Eq, Debug)
pub(all) struct DecisionResult {
  answers : Map[String, DecisionAnswer]
  id : String?
}

///|
extern "js" fn ffi_decision_spec_make(
  input : @ffi.Js,
  spec_json : String,
) -> @ffi.Js =
  #| (input, specJson) => import("effect/ai/Decision").then((D) => {
  #|   const decisions = {};
  #|   for (const d of JSON.parse(specJson)) {
  #|     if (d.kind === "classify") {
  #|       const criteria = {};
  #|       for (const c of d.criteria) criteria[c.label] = c.description;
  #|       decisions[d.name] = D.classify({ instructions: d.instructions, criteria });
  #|     } else if (d.kind === "rate") {
  #|       decisions[d.name] = D.rate({
  #|         instructions: d.instructions,
  #|         criteria: d.criteria.map((c) => (c.description == null ? c.label : c)),
  #|       });
  #|     } else {
  #|       decisions[d.name] = D.probability(
  #|         d.criteria == null ? { instructions: d.instructions } : { instructions: d.instructions, criteria: d.criteria },
  #|       );
  #|     }
  #|   }
  #|   return D.make({ input, decisions });
  #| })

///|
extern "js" fn ffi_decision_decide(
  spec_promise : @ffi.Js,
  input : @ffi.Js,
) -> @ffi.Js =
  #| (specPromise, input) => import("effect/Effect").then((Effect) =>
  #|   import("effect/ai/DecisionModel").then((DM) =>
  #|     Effect.flatMap(Effect.promise(() => specPromise), (def) => DM.decide(def, { input }))))

///|
#module("effect/Effect")
extern "js" fn ffi_decision_unwrap(thunk : () -> @ffi.Js) -> @ffi.Js = "promise"

///|
#module("effect/Effect")
extern "js" fn ffi_decision_flatten(eff : @ffi.Js) -> @ffi.Js = "flatten"

///|
/// Define named decisions over inputs described by `input`.
///
/// ```mbt nocheck
/// let triage = @Ai.DecisionSpec::new(input=@Schema.string(), [
///   (
///     "severity",
///     Rate(instructions="How severe is this report?", levels=[
///       ("low", None),
///       ("high", None),
///     ]),
///   ),
///   (
///     "is_spam",
///     Probability(instructions="Is this spam?", when_true=None, when_false=None),
///   ),
/// ])
/// ```
///
/// - **Upstream**: `effect/ai/Decision.make` (+ `classify` / `rate` / `probability`)
pub fn[In, Enc] DecisionSpec::new(
  input~ : @Schema.Schema[In, Enc],
  decisions : ArrayView[(String, Decision)],
) -> DecisionSpec[In] {
  let spec = Json::array(
    decisions.iter().map(fn(p) { p.1.to_json(p.0) }).collect(),
  )
  ffi_decision_spec_make(@ffi.js(input), spec.stringify()).cast()
}

///|
fn json_num(o : Map[String, Json], key : String) -> Double? {
  match o.get(key) {
    Some(Number(n, ..)) => Some(n)
    _ => None
  }
}

///|
fn json_probabilities(o : Map[String, Json]) -> Map[String, Double] {
  let out : Map[String, Double] = Map([])
  if o.get("probabilities") is Some(Object(ps)) {
    for k, v in ps {
      if v is Number(n, ..) {
        out[k] = n
      }
    }
  }
  out
}

///|
/// Decode one encoded upstream answer.
///
/// - **Extension**: sum view over `ClassifyAnswer | RateAnswer | ProbabilityAnswer`.
pub fn DecisionAnswer::from_json(answer : Json) -> DecisionAnswer {
  guard answer is Object(o) else { Raw(answer) }
  match (json_num(o, "rating"), o.get("label"), json_num(o, "probability")) {
    (Some(rating), Some(String(label)), _) =>
      Rating(
        rating~,
        label~,
        probabilities=json_probabilities(o),
        confidence=json_num(o, "confidence"),
      )
    (None, Some(String(label)), _) =>
      Label(
        label~,
        probabilities=json_probabilities(o),
        confidence=json_num(o, "confidence"),
      )
    (_, _, Some(p)) => Chance(p)
    _ => Raw(answer)
  }
}

///|
fn decode_decision_result(r : @ffi.Js) -> DecisionResult {
  let json = @ffi.ffi_js_to_json(r)
  let answers : Map[String, DecisionAnswer] = Map([])
  let mut id = None
  if json is Object(o) {
    if o.get("answers") is Some(Object(xs)) {
      for k, v in xs {
        answers[k] = DecisionAnswer::from_json(v)
      }
    }
    if o.get("id") is Some(String(s)) {
      id = Some(s)
    }
  }
  { answers, id, }
}

///|
/// Ask the decision model in the environment to answer every decision for `input`.
///
/// - **Extension**: typed front for `DecisionModel.decide` (the generated `decision_model_decide`
///   over opaque `Definition` / `DecideOptions` stays available).
pub fn[In, R : HasDecisionModel] DecisionSpec::decide(
  self : DecisionSpec[In],
  input : In,
) -> @Effect.Effect[DecisionResult, AiError, R] {
  let _cap : (R) -> @Effect.Provided[DecisionModel] = HasDecisionModel::decision_model_cap
  ignore(_cap)
  let raw = ffi_decision_flatten(
    ffi_decision_unwrap(fn() {
      ffi_decision_decide(@ffi.js(self), @ffi.js(input))
    }),
  )
  let eff : @Effect.Effect[@ffi.Js, AiError, R] = @Effect.Effect::decode_error_raw(
    @Effect.unsafe_from_js(raw),
    AiError::from_raw,
  )
  eff.map(decode_decision_result)
}
