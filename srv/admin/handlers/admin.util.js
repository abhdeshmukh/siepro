const createPayloadFormat = (inputObject) => {
  // Create an object to hold the filtered fields
  const fieldsToMap = {
    toUserBusinessRoles: "BusinessRole",
    toPlants: "Plant",
    toCompanies: "CompanyCode",
    toPurchaseOrgs: "PurchaseOrg",
    toEsnData: "Esn",
  };

  for (const key in inputObject) {
    if (fieldsToMap[key]) {
      const entries = fieldsToMap[key];
      // Split the string into an array of items
      if (inputObject[key].length) {
        const items = inputObject[key];
        // Create the array of objects with the specified property
        const mappedItems = items?.map((item) => {
          const obj = {};
          obj[entries] = item;
          return obj;
        });
        inputObject[key] = mappedItems;
      }
    }
  }

  return inputObject;
};
module.exports = {
  createPayloadFormat,
};
