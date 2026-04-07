package org.example.ss03_thuchanh.controller;

import org.example.ss03_thuchanh.model.Employee;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;

import java.util.List;

@Controller
@RequestMapping("/employees")
public class EmployeeController {

    @GetMapping
    public String showEmployeeList(Model model) {
        List<Employee> employees = List.of(
                new Employee(1, "Nguyen Van An", "Dao tao", 8500),
                new Employee(2, "Tran Thi Binh", "Dao tao", 12000),
                new Employee(3, "Le Quang Huy", "Dao tao", 15000)
        );

        model.addAttribute("employees", employees);
        return "employee-list";
    }
}
