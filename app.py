import streamlit as st
from plot_func import plot_matrix, plot_radar
from instructions import request_for

st.title("🚀 成绩查询系统")
name_input = st.text_input("请输入学生姓名：")
if st.button("查询"):
    args = request_for(name_input.capitalize())
    if args:
        st.success(f"找到了 {name_input.capitalize()} 的信息！")
        plot_matrix(args[0])
        plot_radar(*args)
    else:
        st.error("未找到该同学的成绩")

