package com.yxy.controller;

import com.yxy.po.User;
import com.yxy.service.UserService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

import javax.servlet.http.HttpSession;

@Controller
@RequestMapping("/user")
public class UserController {

    @Autowired
    private UserService userService;

    // 显示登录页面
    @GetMapping("/login")
    public String showLoginForm() {
        return "user/login";
    }

    // 处理登录请求
    @PostMapping("/login")
    public String login(@RequestParam("username") String username,
                        @RequestParam("password") String password,
                        HttpSession session,
                        Model model) {
        User user = userService.login(username, password);
        if (user != null) {
            session.setAttribute("user", user);
            return "redirect:/recipe/list";
        } else {
            model.addAttribute("error", "用户名或密码错误");
            return "user/login";
        }
    }

    // 显示注册页面
    @GetMapping("/register")
    public String showRegisterForm() {
        return "user/register";
    }

    // 处理注册请求
    @PostMapping("/register")
    public String register(@RequestParam("username") String username,
                          @RequestParam("password") String password,
                          @RequestParam("confirmPassword") String confirmPassword,
                          Model model) {
        // 验证密码和确认密码是否一致
        if (!password.equals(confirmPassword)) {
            model.addAttribute("error", "密码和确认密码不一致，请重新输入");
            return "user/register";
        }

        User user = new User(username, password, username + "@example.com"); // 使用默认邮箱格式
        user.setEmail(username + "@example.com"); // 设置默认邮箱

        boolean success = userService.register(user);
        if (success) {
            return "redirect:/user/login";
        } else {
            model.addAttribute("error", "注册失败，用户名已存在");
            return "user/register";
        }
    }

    // 退出登录
    @GetMapping("/logout")
    public String logout(HttpSession session) {
        session.invalidate();
        return "redirect:/user/login";
    }

    // 显示个人中心
    @GetMapping("/profile")
    public String showProfile(HttpSession session, Model model) {
        User user = (User) session.getAttribute("user");
        if (user == null) {
            return "redirect:/user/login";
        }
        model.addAttribute("user", user);
        return "user/profile";
    }

    // 显示编辑个人信息页面
    @GetMapping("/edit")
    public String showEditForm(HttpSession session, Model model) {
        User user = (User) session.getAttribute("user");
        if (user == null) {
            return "redirect:/user/login";
        }
        model.addAttribute("user", user);
        return "user/edit";
    }

    // 更新个人信息
    @PostMapping("/update")
    public String updateProfile(@RequestParam("nickname") String nickname,
                               @RequestParam("email") String email,
                               @RequestParam(value = "phone", required = false) String phone,
                               @RequestParam(value = "bio", required = false) String bio,
                               @RequestParam(value = "gender", required = false) Integer gender,
                               HttpSession session,
                               Model model) {
        User user = (User) session.getAttribute("user");
        if (user == null) {
            return "redirect:/user/login";
        }

        user.setNickname(nickname);
        user.setEmail(email);
        user.setPhone(phone);
        user.setBio(bio);
        user.setGender(gender);

        boolean success = userService.updateUser(user);
        if (success) {
            session.setAttribute("user", user);
            model.addAttribute("msg", "更新成功");
        } else {
            model.addAttribute("error", "更新失败");
        }

        model.addAttribute("user", user);
        return "user/edit";
    }
}