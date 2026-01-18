# 我的C++项目模板

使用cmake构建项目，Makefile封装命令

![](/home/hlt/things_i_explore/cpp_project_temp/imgs/proj_struct.png)

## make的功能

- `make` 默认debug编译
- `make debug` debug编译
  - 有`BUILD_DEUBG`，用于调试，如：
  ```c++
  #ifdef BUILD_DEBUG 
      std::cout << "Hello debug mode" << std::endl;
  #endif
  ```
- `make release`，release编译，没有`BUILD_DEBUG`宏

- `make run`默认是`make run_deubg`，运行debug编译的可执行程序
- `make run_debug`
- `make run_release`
- `make debug_proc`用gdb调试debug编译的程序
- `make clean` 清楚`build`和`bin`文件夹
