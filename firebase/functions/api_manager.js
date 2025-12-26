const axios = require("axios").default;
const qs = require("qs");

async function _elevenlabsListVoicesCall(context, ffVariables) {
  if (!context.auth) {
    return _unauthenticatedResponse;
  }

  var url = `https://api.elevenlabs.io/v2/voices`;
  var headers = {
    "content-type": `application/json`,
    "xi-api-key": `sk_d8f343b9066820c8e2c8ac663130f268abe0289f68031498`,
  };
  var params = {};
  var ffApiRequestBody = undefined;

  return makeApiRequest({
    method: "get",
    url,
    headers,
    params,
    returnBody: true,
    isStreamingApi: false,
  });
}
async function _elevenlabsListAgentsCall(context, ffVariables) {
  if (!context.auth) {
    return _unauthenticatedResponse;
  }

  var url = `https://api.elevenlabs.io/v1/convai/agents`;
  var headers = {
    "content-type": `application/json`,
    "xi-api-key": `sk_d8f343b9066820c8e2c8ac663130f268abe0289f68031498`,
  };
  var params = {};
  var ffApiRequestBody = undefined;

  return makeApiRequest({
    method: "get",
    url,
    headers,
    params,
    returnBody: true,
    isStreamingApi: false,
  });
}
async function _elevenlabsListAgentEnglishToJapaneseCall(context, ffVariables) {
  if (!context.auth) {
    return _unauthenticatedResponse;
  }
  var agentId = ffVariables["agentId"];

  var url = `https://api.elevenlabs.io/v1/convai/agents/${agentId}`;
  var headers = {
    "content-type": `application/json`,
    "xi-api-key": `sk_d8f343b9066820c8e2c8ac663130f268abe0289f68031498`,
  };
  var params = {};
  var ffApiRequestBody = undefined;

  return makeApiRequest({
    method: "get",
    url,
    headers,
    params,
    returnBody: true,
    isStreamingApi: false,
  });
}
async function _elevenlabsListToolsCall(context, ffVariables) {
  if (!context.auth) {
    return _unauthenticatedResponse;
  }

  var url = `https://api.elevenlabs.io/v1/convai/tools`;
  var headers = {
    "content-type": `application/json`,
    "xi-api-key": `sk_d8f343b9066820c8e2c8ac663130f268abe0289f68031498`,
  };
  var params = {};
  var ffApiRequestBody = undefined;

  return makeApiRequest({
    method: "get",
    url,
    headers,
    params,
    returnBody: true,
    isStreamingApi: false,
  });
}
async function _elevenlabsListConversationsCall(context, ffVariables) {
  if (!context.auth) {
    return _unauthenticatedResponse;
  }

  var url = `https://api.elevenlabs.io/v1/convai/conversations`;
  var headers = {
    "content-type": `application/json`,
    "xi-api-key": `sk_d8f343b9066820c8e2c8ac663130f268abe0289f68031498`,
  };
  var params = {};
  var ffApiRequestBody = undefined;

  return makeApiRequest({
    method: "get",
    url,
    headers,
    params,
    returnBody: true,
    isStreamingApi: false,
  });
}
async function _elevenlabsListConversationDetailsCall(context, ffVariables) {
  if (!context.auth) {
    return _unauthenticatedResponse;
  }
  var conversationId = ffVariables["conversationId"];

  var url = `https://api.elevenlabs.io/v1/convai/conversations/${conversationId}`;
  var headers = {
    "content-type": `application/json`,
    "xi-api-key": `sk_d8f343b9066820c8e2c8ac663130f268abe0289f68031498`,
  };
  var params = {};
  var ffApiRequestBody = undefined;

  return makeApiRequest({
    method: "get",
    url,
    headers,
    params,
    returnBody: true,
    isStreamingApi: false,
  });
}

/// Helper functions to route to the appropriate API Call.

async function makeApiCall(context, data) {
  var callName = data["callName"] || "";
  var variables = data["variables"] || {};

  const callMap = {
    ElevenlabsListVoicesCall: _elevenlabsListVoicesCall,
    ElevenlabsListAgentsCall: _elevenlabsListAgentsCall,
    ElevenlabsListAgentEnglishToJapaneseCall:
      _elevenlabsListAgentEnglishToJapaneseCall,
    ElevenlabsListToolsCall: _elevenlabsListToolsCall,
    ElevenlabsListConversationsCall: _elevenlabsListConversationsCall,
    ElevenlabsListConversationDetailsCall:
      _elevenlabsListConversationDetailsCall,
  };

  if (!(callName in callMap)) {
    return {
      statusCode: 400,
      error: `API Call "${callName}" not defined as private API.`,
    };
  }

  var apiCall = callMap[callName];
  var response = await apiCall(context, variables);
  return response;
}

async function makeApiRequest({
  method,
  url,
  headers,
  params,
  body,
  returnBody,
  isStreamingApi,
}) {
  return axios
    .request({
      method: method,
      url: url,
      headers: headers,
      params: params,
      responseType: isStreamingApi ? "stream" : "json",
      ...(body && { data: body }),
    })
    .then((response) => {
      return {
        statusCode: response.status,
        headers: response.headers,
        ...(returnBody && { body: response.data }),
        isStreamingApi: isStreamingApi,
      };
    })
    .catch(function (error) {
      return {
        statusCode: error.response.status,
        headers: error.response.headers,
        ...(returnBody && { body: error.response.data }),
        error: error.message,
      };
    });
}

const _unauthenticatedResponse = {
  statusCode: 401,
  headers: {},
  error: "API call requires authentication",
};

function createBody({ headers, params, body, bodyType }) {
  switch (bodyType) {
    case "JSON":
      headers["Content-Type"] = "application/json";
      return body;
    case "TEXT":
      headers["Content-Type"] = "text/plain";
      return body;
    case "X_WWW_FORM_URL_ENCODED":
      headers["Content-Type"] = "application/x-www-form-urlencoded";
      return qs.stringify(params);
  }
}

module.exports = { makeApiCall };
