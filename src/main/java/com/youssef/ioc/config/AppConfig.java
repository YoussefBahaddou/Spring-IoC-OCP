package com.youssef.ioc.config;

import com.youssef.ioc.persistence.*;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.context.annotation.*;
import org.springframework.context.support.PropertySourcesPlaceholderConfigurer;

import java.util.Map;

@Configuration
@PropertySource("classpath:app.properties")
public class AppConfig {

    
    private final Map<String, IDataService> candidates;

    public AppConfig(Map<String, IDataService> candidates) {
        this.candidates = candidates;
    }

    @Value("${dao.target:dao}")
    private String target;

    @Bean(name = "dataService")
    @DependsOn("propertySourcesPlaceholderConfigurer")
    public IDataService selectedDao() {
        IDataService bean = candidates.get(target);
        if (bean == null) {
            throw new IllegalArgumentException("Implémentation inconnue: " + target + " (dao|dao2|FileDataService|RestDataService)");
        }
        return bean;
    }

    
    @Bean
    public static PropertySourcesPlaceholderConfigurer propertySourcesPlaceholderConfigurer() {
        return new PropertySourcesPlaceholderConfigurer();
    }
}
