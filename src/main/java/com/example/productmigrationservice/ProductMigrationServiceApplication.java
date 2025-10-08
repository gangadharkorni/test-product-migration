package com.example.productmigrationservice;

import com.example.productmigrationservice.config.ApiProperties;
import org.springframework.boot.SpringApplication;
import org.springframework.boot.autoconfigure.SpringBootApplication;
import org.springframework.boot.context.properties.EnableConfigurationProperties;

@SpringBootApplication
@EnableConfigurationProperties(ApiProperties.class)
public class ProductMigrationServiceApplication {

	public static void main(String[] args) {
		SpringApplication.run(ProductMigrationServiceApplication.class, args);
	}

}
