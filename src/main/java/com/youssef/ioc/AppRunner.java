package com.youssef.ioc;

import com.youssef.ioc.service.ICalculatorService;
import org.springframework.context.annotation.AnnotationConfigApplicationContext;
import org.springframework.context.annotation.ComponentScan;
import org.springframework.context.annotation.Configuration;

@Configuration
@ComponentScan(basePackages = {"com.example.dao", "com.example.metier", "com.example.config"})
public class AppRunner {
    public static void main(String[] args) {
        AnnotationConfigApplicationContext ctx = new AnnotationConfigApplicationContext();

        
        
        
        
        

        
        

        ctx.register(AppRunner.class);
        ctx.refresh();

        ICalculatorService metier = ctx.getBean(ICalculatorService.class);
        System.out.println("Résultat = " + metier.calcul());
        ctx.close();
    }
}
