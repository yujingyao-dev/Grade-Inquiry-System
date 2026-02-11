import streamlit as st
import plotly.graph_objects as go

def plot_matrix(personal_res):
    col1, col2, col3, col4, col5, col6 = st.columns(6)
    col1.metric("语文", personal_res['chinese'])
    col2.metric("数学", personal_res['math'])
    col3.metric("外语", personal_res['english'])
    col4.metric("物理", personal_res['physics'])
    col5.metric("化学", personal_res['chemistry'])
    col6.metric("生物", personal_res['biology'])

def plot_radar(personal_res:dict, avg_res:dict, lo_res:float, hi_res:float):
    name = personal_res['name']
    categories = list([i.capitalize() for i in personal_res.keys()])[2:]
    personal_values = list(personal_res.values())[2:]
    avg_values = list(avg_res.values())

    personal_values_closed = personal_values + [personal_values[0]]
    avg_values_closed = avg_values + [avg_values[0]]
    categories_closed = categories + [categories[0]]

    # --- 创建 Plotly 雷达图 ---
    fig = go.Figure()
    fig.add_trace(go.Scatterpolar(
        r=personal_values_closed,
        theta=categories_closed,
        mode = 'lines+markers+text', # 关键：设置为点+文字模式
        text=personal_values,
        textposition = "bottom center",
        fill='toself',
        line = dict(
            width=2
        ),
        name=name
    ))

    fig.add_trace(go.Scatterpolar(
        r=avg_values_closed,
        theta=categories_closed,
        mode = 'lines+markers', # 关键：设置为点+文字模式
        fill='none',
        line = dict(
            dash='dash',
            width=1,
            color="red"
        ),
        name='Average'
    ))

    fig.update_layout(
        polar=dict(
            radialaxis=dict(
                showline=False,         # 强制关闭轴线
                showticklabels=False,   # 隐藏数字刻度
                ticks='',                # 移除刻度小短线
                range=[lo_res, hi_res]
            )
        ),
        showlegend=True
    )
    # fig.show()
    st.plotly_chart(fig, use_container_width=True)
