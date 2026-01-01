package com.youssef.ioc.config;

import com.youssef.ioc.persistence.*;
import com.youssef.ioc.persistence.*;
import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Configuration;

@Configuration
public class BeanAliasConfig {
    
    @Bean(name = "dataService")
    public IDataService daoAlias(RestDataService target) {
        return target; 
    }
}
