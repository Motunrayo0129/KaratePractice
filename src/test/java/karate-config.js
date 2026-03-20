function fn() {
    var env = karate.env;
    if(!env){
        env = 'dev'
    }
    var config = {
        env: env,
        myVarName: 'hello Motunrayo',
        baseUrl: 'https://gorest.co.in',
        tokenID: '5e6cffea5cce482f657f23430c523b5c6a5fbc7d8c38a87cee2c9d7879fcf580',
        userID: 8403566
    }
    if(env == 'dev'){
        // customize
    } else if(env == 'e2e'){
        // customize
    }
    return config;
}
