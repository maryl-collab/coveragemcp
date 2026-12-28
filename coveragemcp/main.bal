import ballerina/http;
import ballerina/log;
import ballerina/mcp.v2 as mcpv2;

final http:Client apiClient = check new ("https://virtserver.swaggerhub.com/Keralty1/coverage-api/V.1.0.2");
listener mcpv2:StreamableHttpListener mcpCoverageListener = new (listenTo = 9091);


@mcpv2:StreamableHttpServiceConfig {
    info: {
        name: "\"Coverage_API\"",
        version: "\"V.1.0.2\""
    }
}
service mcpv2:StreamableHttpService /mcp on mcpCoverageListener {

    # consultarEncabezadoCovertura
    #
    # + payload -
    # + return - The API response, or an error if the request fails
    isolated remote function consultarEncabezadoCovertura(coverageHeader_body payload) returns json|error {
        log:printInfo("Proxying request to: " + string `/coverageHeader`);
        json response = check apiClient->post(string `/coverageHeader`, payload);
        return response;
    }

    # contactInformationPractitioner
    #
    # + payload -
    # + return - The API response, or an error if the request fails
    isolated remote function contactInformationPractitioner(coverageRequest_body payload) returns json|error {
        log:printInfo("Proxying request to: " + string `/coverageRequest`);
        json response = check apiClient->post(string `/coverageRequest`, payload);
        return response;
    }

}
