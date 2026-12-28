# Full Range example

Filters can be set into **`lspk.yml`**, whit a logical syntax.

Filters can be both IIR or FIR types, see the example `lspk.yml` file.

PAY ATTENTION to potential positive gains:

- **`flat_gain`**  Indicates the gain in the flat region of an FIR filter that, by design, exhibits a certain offset. This is not necessary for IIR filters, as they are typically flat at 0.0 dB.
- **`max_gain`**  It is NEEDED for a proper calculation of the headroom.

## IIR filtering

Filter data is defined verbosely with CamillaDSP syntax.


## FIR filtering

Filter data is defined verbosely with CamillaDSP syntax. Also the correspondig coefficient PCM files must exist under their corresponding SAMPLERATE folder.

The PCM files provided here are fake ones, just to illustrate `.pcm` files naming

