import ballerina/http;

type Greeting record {|
    string message;
    string platform;
|};

service / on new http:Listener(8080) {
    resource function get greeting() returns Greeting {
        Greeting g = {
            message: "Hello from OpenChoreo Platform!",
            platform: "WSO2 DevOps Demo"
        };
        return g;
    }
}
