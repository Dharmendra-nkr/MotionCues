package com.example.mc

import android.content.Context
import android.graphics.*
import android.view.View
import android.view.MotionEvent

class MotionCueOverlay(context: Context) : View(context) {

    private val paint = Paint(Paint.ANTI_ALIAS_FLAG)
    private val dots = mutableListOf<PointF>()
    private var motionX = 0f
    private var motionY = 0f

    init {
        setBackgroundColor(Color.TRANSPARENT)
        setWillNotDraw(false)
        paint.color = Color.argb(180, 255, 255, 255)

        // Create sample dots (we'll animate later)
        repeat(12) {
            dots.add(
                PointF(
                    (Math.random() * 1080).toFloat(),
                    (Math.random() * 2000).toFloat()
                )
            )
        }
    }
    fun updateMotion(x: Float, y: Float) {
        motionX = x
        motionY = y
    }
    override fun onDraw(canvas: Canvas) {
        super.onDraw(canvas)

        // Apply damping for smooth glide effect
        motionX *= 0.92f
        motionY *= 0.92f

        for (dot in dots) {
            dot.x += motionX
            dot.y += motionY

            // screen wrap
            if (dot.x < 0) dot.x = width.toFloat()
            if (dot.x > width) dot.x = 0f
            if (dot.y < 0) dot.y = height.toFloat()
            if (dot.y > height) dot.y = 0f

            canvas.drawCircle(dot.x, dot.y, 10f, paint)
        }

        invalidate()
    }

    override fun onTouchEvent(event: MotionEvent?): Boolean {
        // Don't consume touch events - let them pass through
        return false
    }
}
