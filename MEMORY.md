# MEMORY.md

Persistent project state for agents. Read at the start of a task; update when a decision or status changes. Keep entries short and current, and delete what is no longer true.

Last reviewed: 2026-11-24

## Decisions

- DI is constructor injection through `ServiceProvider`. No SwiftUI `Environment` for services, no singletons inside features.
- `CoffeeShopApp` uses `AppServiceProvider.live`, which is backed by local services and `DeveloperPreview` data. Switch to `AppServiceProvider.liveWithSupabase()` to hit Supabase. Previews always use `live`.
- Networking is a hand-written PostgREST client (`URLSessionNetworkClient` + routers), not the Supabase Swift SDK.
- The access token refreshes after the splash screen and when the app returns to the foreground (`refreshSessionIfNeeded`). If refresh fails, Keychain is cleared and the user goes to Login.
- Favorites store coffee IDs only. The app fetches the coffee rows separately with `id=in.(...)`.
- Payment methods store `brand` + `last4` only. Add-card limits live in `CardFormLimit` (ISO/IEC 7812 length + Luhn, brand lengths, CVV 3 or Amex 4, expiry through the end of MM/YY). The name field keeps letters and spaces only.
- `AppTextField` (`Components/`) is the shared text field for names and other typed input. `sanitize` is optional and runs before the keystroke appears. `borderColor` draws a 1-point stroke when it is set. `textAreaHeight` turns that field into a wrapping text area of the given height. The payment method form passes `Color.Payment` for the caret and placeholder and keeps its own border, because the icons sit outside the field. The address form passes `Color.Delivery.formFieldBorder`. Login and sign-up still use `IconTextField`.
- `AppButton` (`Components/`) is the shared full-width button. The screen passes SwiftUI `Color` and `Font`. `color` tints the title and icon, `background` fills the bar, and `borderColor` is an optional stroke. `iconName` is an asset name, or `nil` for text only. The fill sits inside the label so the whole bar receives the tap.
- Delete confirmation is `PaymentMethodRemoveAlertView`, opened from Delete Payment Method with `.sheet(isPresented:)`. `showsRemoveConfirmation` is a settable `var` so the view can pass `$viewModel.showsRemoveConfirmation`. An `.overlay` cannot cover the navigation bar. Copy matches the Figma dialog (Spanish). Confirm calls `deletePaymentMethod` and then leaves the form so the list refreshes. The dialog names the saved card, not a number typed into the form.
- Coffee images are public HTTPS URLs loaded with Kingfisher, not asset names.
- Payment methods uses one `LoadState`: `loading`, `refreshing`, `failed`, `refreshFailed`, `loaded`. Returning from `PaymentMethodFormView` uses `refreshing`, so an existing list stays on screen. Add and edit share that screen through `formRoute: PaymentMethodFormMode`. Edit prefills name, expiry, and default, and shows `brand` + `last4`. A new number replaces them and then requires a CVV. `updatePaymentMethod` writes the same columns as add.
- Commits use Conventional Commits from 2026-11-02 on (see "Commits" in `AGENTS.md`). Earlier history uses plain sentences; do not rewrite it.
- New features follow `.cursor/skills/feature-creation-skill/SKILL.md`. A screen starts from a Figma frame URL (`get_design_context`); the response is a visual reference, not code to paste. Fill **Feature notes** there when a decision is feature-specific and not yet a permanent rule.
- Delivery Address assets live in `Assets.xcassets/Settings/DeliveryAddresses/`. Colors are `Color.Delivery` with a light and a dark value, same pattern as `Color.Payment`. The list screen and the add-address form use different palettes. Tab-bar icons stay on the existing tab assets.
- Delivery addresses store `label`, `category` (`home`, `office`, `parents`, `family`), `street`, `details`, `zip_code`, `city`, `state`, `instructions`, optional coordinates, and `is_default`. Empty string when a location field is unknown. At most one default per user. `live` uses `DeliveryAddressesService`. `liveWithSupabase()` uses `RemoteDeliveryAddressesService`. Add and edit share `AddNewAddressView` through `formRoute: DeliveryAddressFormMode` on the list view model. The form shows category tags; a tap sets `userAddress.category` and leaves one tag active. Edit prefills `DeliveryAddressForm.editing`.

## Feature status

| Feature | Local service | Remote service | UI |
| --- | --- | --- | --- |
| Auth (login, sign-up, session) | `AuthService` | `RemoteAuthService` | Done. Google / Apple sign-in and forgot password are stubs. |
| Catalog | `CoffeeCatalogService` | `RemoteCoffeeCatalogService` | Done |
| Coffee detail | `CoffeeDetailsService` | `RemoteCoffeeDetailsService` | Done |
| Favorites | `FavoritesService` | `RemoteFavoritesService` | Done |
| Payment methods | `PaymentMethodsService` | `RemotePaymentMethodsService` | List, add, edit, and delete confirmation done. Save stays disabled until the form is valid. Persists `brand` + `last4` only. |
| Order (cart) | `OrderService` | None | UI done. `handlePlaceOrder` is a TODO. `002_orders.sql` exists but is not wired. |
| Settings | `SettingsService` | None | Done |
| Checkout | None | None | Placeholder, not reachable from navigation |
| Edit Profile, Order History, Promos, Help Center | None | None | Placeholder views with empty view models |
| Delivery Addresses | `DeliveryAddressesService` | `RemoteDeliveryAddressesService` | List, empty state, default selection, and push to add or edit via `DeliveryAddressFormMode`. The form UI is a stub. |

## Known gaps

- `CoffeeShopTests` and `CoffeeShopUITests` contain only Xcode templates. There are no real tests yet.
- `AppTab.notification` has no tab.
- `OrderHistoryEntry` is an empty struct.
- `OrderViewModel.handleretryLoad()` is misspelled (should be `handleRetryLoad`).
- `CoffeeShop/Models/` and `CoffeeShop/Utils/` are empty folders.
- The build currently has 2 warnings.

## Environment

- Git hooks live in `.githooks/` (versioned). Each clone must run `git config core.hooksPath .githooks` once. `commit-msg` removes the `Co-authored-by: Cursor` trailer that Cursor adds to agent commits.

- `CoffeeShop/Secrets.plist` is gitignored and holds `SUPABASE_URL` and `SUPABASE_ANON_KEY`. Without it, `APIConfig` returns empty strings and remote services fail. Never read its values; see "Secrets" in `AGENTS.md`.
- To seed payment methods, sign up in the app first, then run `010_payment_methods_seed.sql` with that email.
- To seed delivery addresses, run `012_delivery_addresses_seed.sql` with that email after `011_delivery_addresses.sql`.
- For local testing, turn off "Confirm email" in Supabase Auth so sign-up logs the user in immediately.
