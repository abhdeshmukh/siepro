const cds = require("@sap/cds");
if (process.env.NODE_ENV !== "production") {
  const { cds_launchpad_plugin } = require("cds-launchpad-plugin");

  // Enable launchpad plugin
  cds.once("bootstrap", (app) => {
    const handler = new cds_launchpad_plugin();
    app.use(handler.setup({ theme: "sap_horizon", version: "1.99.0" }));
  });
}

var multer = require("multer");
const fileupload = require("./utils/fileupload.handler");
var upload = multer({ dest: "uploads/" });

cds.on("bootstrap", (app) => {
  app.use(cds.middlewares.before);
  app.post("/fileUploader", upload.single("File"), (req, res) =>
    fileupload(req, res),
  );
});

const getUserDetails = async (userId) => {
  const db = await cds.connect.to("db");
  const { UserInfo, UserRolesAssignments } = db.entities;
  const userDetails = await db.read(UserInfo).where({ ID: userId });
  userDetails[0].toBusinessRoles = (
    await db.read(UserRolesAssignments).where({ GID: userDetails[0].GID })
  ).map((b) => b.BusinessRole);
  return userDetails[0];
};

cds.middlewares.before = [
  cds.middlewares.context(),
  cds.middlewares.trace(),
  cds.middlewares.auth(),
  async function ctx_user(req, res, next) {
    const ctx = cds.context;
    const contxPath = ctx?.http?.req?.url;
    if (
      ctx?.user?.roles &&
      Object.keys(ctx.user.roles).length > 0 &&
      !Object.keys(ctx?.user?.roles)?.includes("ADMIN")
    ) {
      const userId = cds.context.user.id;
      const userDetails = await getUserDetails(userId);
      ctx.context.user = new cds.User({
        id: userId,
        roles: userDetails?.toBusinessRoles,
        attr: {
          ...userDetails,
        },
      });
    }
    next();
  },
  cds.middlewares.ctx_model(),
];
