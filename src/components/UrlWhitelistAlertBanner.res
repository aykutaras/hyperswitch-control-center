open Typography

module Base = {
  @react.component
  let make = (~heading, ~description, ~wrapperClass="") => {
    <div className={`${wrapperClass} w-fit`}>
      <AlertV2Binding
        alertType=Warning
        slot={{
          slot: <div className="flex items-start gap-2">
            <Icon name="nd-toast-warning" size=20 className="text-nd_yellow-500 shrink-0" />
            <div className="flex flex-col gap-1">
              <p className={body.md.semibold}> {heading->React.string} </p>
              <p className={body.md.regular}>
                {`${description} To request whitelisting, contact `->React.string}
                <a
                  href=GlobalVars.supportMailtoUrl
                  className="text-nd_primary_blue-450 hover:underline cursor-pointer">
                  {GlobalVars.supportEmail->React.string}
                </a>
                {"."->React.string}
              </p>
            </div>
          </div>,
          maxHeight: "none",
        }}
      />
    </div>
  }
}

// Both banners stay empty. They describe the hosted service's allowlist for
// webhook and connector URLs and send merchants to Juspay's support address,
// while this dashboard's router reaches any public host. Kept as components so
// the screens that place them need no change.
module Webhook = {
  @react.component
  let make = () => React.null
}

module Connector = {
  @react.component
  let make = (~connector as _: ConnectorTypes.connectorTypes) => React.null
}
