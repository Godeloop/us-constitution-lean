import USConstitution.Model

namespace USConstitution

/-- Amendment XXVII ¶1. Congressional compensation.

No law, varying the compensation for the services of the Senators and Representatives, shall
take effect, until an election of Representatives shall have intervened.
-/
def am27_0_1 : Provision where
  citation := .amendment 27 0 1
  rules := [
    ban .compensationLaw .takeEffect
      (fun c => (c.fact .variesPayForCongressionalService) && !(c.fact .houseElectionIntervenedSinceLaw))]

def amendmentXXVIIProvisions : List Provision := [
  am27_0_1]

end USConstitution
