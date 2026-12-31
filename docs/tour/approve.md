<!-- SPDX-License-Identifier: MIT -->

<a href="../../change/CHG0001-normal-change.md"><img src="../images/ui/hero-approve.svg" width="100%" alt="Open the change"></a>

# Ask first

Before anything touches production, someone has to say yes. And it may not be the person who built it.

A good request answers the awkward questions first.

| Question | This change |
|---|---|
| When? | Saturday, 01:00 to 03:00 |
| What could go wrong? | Bad input data |
| How do we know it worked? | Run the test again, in production |
| How do we undo it? | Put back the saved copy |
| When do we give up? | Not right by **02:30**, then undo it |

<details>
<summary><b>Why write down the time to give up?</b></summary>
<br>

Because at 02:25, everyone believes the fix is five minutes away. Decide it in daylight.

</details>

The change is written in full, ready to enter. It has not been entered in ServiceNow yet.

<p align="right"><a href="release.md"><img src="../images/ui/button-next.svg" height="48" alt="Next: Release it"></a></p>

<p align="right"><a href="release.md">Release it</a></p>

## Open it

- [The change](../../change/CHG0001-normal-change.md)
- [Who plays which part](../../change/SERVICENOW-PDI-SETUP.md)
- [More on ServiceNow](../built-with/servicenow.md)

---

[Front page](../../README.md) · [Back: Test it](test.md)
