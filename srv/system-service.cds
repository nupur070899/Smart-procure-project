@path: '/system'
service SystemService {
    function ping() returns String;
    function info() returns {
        application : String;
        version     : String;
        environment : String;
        timestamp   : DateTime;
    };
}