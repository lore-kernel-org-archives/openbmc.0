Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30492606A31A
	for <openbmc@archiver.kernel.org>; Tue, 22 Dec 2026 02:46:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=baFUjQCC
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jtff62Qftz3bbx;
	Tue, 22 Dec 2026 13:46:38 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::836"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797816063;
	cv=none; b=Gv0LDwef1GxPnuQFiPV+ICw3PoZGBMBWobZ+nK9hPlEIAvf8r4uapySMRZ9t7bA6iA0Cc/OUx+QJzRFinVxJbfPOUrGMKSt6PyGqHaihobemXs3bQh70oChgZ5R00RYXJSIEbGcN4KyPCHlvJ2TG/0U83T2yByd/9OPDFi+E434Uqt2otZwQPICxIGXZAop1IviiGPFkZvb4BXZ9SMONy16S0pdtZ4rRoyS/S+GQbB4teJUOKdYDleEK8qpQubuMeXotPERORxItPzEZoQ+wMPHQl17gW0bWlnJrRme3vPRKBx7EcEjM+0NPQzNqUdu7rOV8MoVrQavaXuM7XiNgbw==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797816063; c=relaxed/relaxed;
	bh=+2wItnhYH42VvpundlrN5gZqpqRgqKJYe1L2qXJ3bhM=;
	h=From:To:Cc:Subject:Date:Message-ID:MIME-Version; b=Tc11FUTb/Y5WZtv99TlS4HvxvNDcXX9HSxbxxPgGn4Wnm6uXvDFiQ8hMT+je0bcp2WUVw35v7qlS7cK0jo5Fuy5yd3CzZ8UUUW7pxeqvlf5MHBPO3oDBYUOipdWxelERKlIIHHE/8+2mmZ3DiBp/s381EwlTyaT3oSXiTqej5Ph2SZda6C5r03Ih6xsLgOFJbDWJYWdsekCqraAJ5DHXBBNzWTgS+MOor25unxcBT1oJyJlL54zaWdpYFwPAb4jXKVQ4tP675Ix0j3ZRg2CPSOzWGsLGZ2NqUW/dTJckQTlTSFfg8WHPMskohToFHUJaze0vbFrbllk8BWYH0iXmLw==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=baFUjQCC; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::836; helo=mail-qt1-x836.google.com; envelope-from=gyf161023@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=baFUjQCC;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2607:f8b0:4864:20::836; helo=mail-qt1-x836.google.com; envelope-from=gyf161023@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-qt1-x836.google.com (mail-qt1-x836.google.com [IPv6:2607:f8b0:4864:20::836])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jt0nn54CKz30Wh
	for <openbmc@lists.ozlabs.org>; Mon, 21 Dec 2026 12:21:01 +1100 (AEDT)
Received: by mail-qt1-x836.google.com with SMTP id d75a77b69052e-56036ab118dso31881191cf.0
        for <openbmc@lists.ozlabs.org>; Sun, 20 Dec 2026 17:21:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797816059; x=1798420859; darn=lists.ozlabs.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=+2wItnhYH42VvpundlrN5gZqpqRgqKJYe1L2qXJ3bhM=;
        b=baFUjQCC/frlxzCohqrE1v59y2t5aJAbZghIhbzi6y2DDv9XlEVwNcDyHfCVH/RQ9L
         SNdTxXcx2W2aPjINM2hZcO/uMu2vfmrFkMB2ClkEKX18K4KrCNEON0bHhp1OK2dsVTFq
         xeGfjeVnYZBeacwJeoLtkJUMzT72210YUaYmROVnrsZXYEuhDB1PuEhiT3fHC4uqECCB
         GMOzEs2UNPf/ix7RWNhzm7Z/013x51SVVgf4V+HhGYF8Pl0HhOgwZitgK1qfUm/mrxsw
         BwIpo2RJ/yO9ymoY+IwQDQin/1rdTS7T0LFfGMvJLISpxGD/i0zRHE+9hNQciSB2OUhs
         bEXw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797816059; x=1798420859;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+2wItnhYH42VvpundlrN5gZqpqRgqKJYe1L2qXJ3bhM=;
        b=VbNIPK2l1buKVVIBFt5uRFLZv5murQ3px0YzKRdhV/upX1NMGguZfDMsQbjSoT9Dol
         BoGlkpKLysN2vDCDk0mLa9qiAkU906B1lxGNFeTMoyPKoNaxXUIw/n8IHEvl8a++NIql
         M48jeyR8hyX8mRLEYIQ+hrOUigasqcs2/pAcpsAdOFIf85SucqV+vQzU3SL/0L4KW9LB
         i7GboZToF3yPeQZWTg70NFQ/D86SxgO9e+g51nEBvvaWXLOKXXK5yErDoDaN9M39v7Ry
         ulofSuJ3V9gKWbGQN5djwVQTT2ebm52XsilfSTsSzdseLQOisZw0myyzFfYSKWhxXRrd
         /yYw==
X-Forwarded-Encrypted: i=1; AL+hErF7kllFlSg2DieWd6/0G5bgwRThQMMgmEs97EZcdYQH8ez8/0gyzGrtbTAlRFiSFI1eG3E80DgS@lists.ozlabs.org
X-Gm-Message-State: AB4q+uFrNXTkCtUQHJMzr/sAPdBnin7r/O2xIkIl0MW4pkI1kJyWT46m
	G/QoPwvdYVDtangOYAWxUDZ27Mn4pT/twF3u5fWqMdpDWkuoEraV+YVz
X-Gm-Gg: AZFdTZewnVePmVL3TkLfPOTfDV1KvEgraOsMkhiz2X1IxvrBMEBung/LrUJfM6CC2M7
	euprDK+PQbtWcPQt551YzqH9jNuhB0B4RdWyqEKB+izBXEwR+Rn2M7IeM8rLPRbd+8Fd2SF0oU5
	iifV8dWem1C5Zko+Wj7jzfT/tTMJkRpibTANgsrPAc8zvuTpmawRSqODX9vEKRm2sOUbMiXgIbm
	IWI1/sVvqfgkSWJ+He3n3QQw/Rl1mJai9FveiumFBsUiRsau8whbGGfJ2YwiYNRb9vZaZokJAQ+
	xI7lef1cuLVpu0Lg+NoOAS0+IsIYNLtMt9IT5miMY70CsBvV9C/y4ikBHkQ0l/ETAgVRpphUfn/
	aFOZN3bKzrSN2qhF/EYSZXTezsL0jbut/lK4KwqM11t94j6nfOalRZZNEpMKMeEKuD0q4NPIhiV
	MKRDZNj/HraEdo+6fkRjDFLoUvEap22EkIPhphSSM7LZLduSq+JgKcj3nOO0LX6GxTylVSMnRm5
	qeyz+ZHmUk5tOncMcV0QobB1PT9BLTLC7gG6GUmO9CUr79KRF/zNEwyvLMttTm1RXIulGJwj9w0
	CYzRe9Wib6ATdlFxFgUfK+4252hC0hbAqohnM9PdGW7n3/9e9MI/MMGlK5OgEObHjG5vV+ME3pA
	h0rVQLcq02xL/+Cb1YCSztcPZ+it0uw==
X-Received: by 2002:a05:622a:512:b0:55e:e89:9f32 with SMTP id d75a77b69052e-56066a01896mr109311371cf.37.1797816058801;
        Sun, 20 Dec 2026 17:20:58 -0800 (PST)
Received: from LAPTOP-DPAKMOI4.it.purdue.edu (pal-210-106-74.itap.purdue.edu. [128.210.106.74])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5606fb3b58fsm42628741cf.11.2026.12.20.17.20.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 17:20:58 -0800 (PST)
From: Yifei Gao <gyf161023@gmail.com>
To: Eddie James <eajames@linux.ibm.com>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Joel Stanley <joel@jms.id.au>,
	Andrew Jeffery <andrew@codeconstruct.com.au>,
	Ryan Chen <ryan_chen@aspeedtech.com>,
	Billy Tsai <billy_tsai@aspeedtech.com>
Cc: linux-media@vger.kernel.org,
	openbmc@lists.ozlabs.org,
	linux-arm-kernel@lists.infradead.org,
	linux-aspeed@lists.ozlabs.org,
	Yifei Gao <gyf161023@gmail.com>
Subject: [PATCH] media: aspeed: Serialize resolution work with the v4l2 paths
Date: Mon, 21 Dec 2026 01:20:51 +0000
Message-ID: <20261221012052.21507-1-gyf161023@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Mailing-List: openbmc@lists.ozlabs.org
List-Id: <openbmc.lists.ozlabs.org>
List-Help: <mailto:openbmc+help@lists.ozlabs.org>
List-Owner: <mailto:openbmc+owner@lists.ozlabs.org>
List-Post: <mailto:openbmc@lists.ozlabs.org>
List-Subscribe: <mailto:openbmc+subscribe@lists.ozlabs.org>,
  <mailto:openbmc+subscribe-digest@lists.ozlabs.org>,
  <mailto:openbmc+subscribe-nomail@lists.ozlabs.org>
Precedence: list
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

aspeed_video_resolution_work() runs mode detection and starts frames
without any lock, racing with open(), S_INPUT, start_streaming() and
buf_queue(). Concurrent detections steal each other's results, and
concurrent frame starts can leak the BCD buffer. If stop_streaming()
runs between the worker's STREAMING test and start_frame, the engine
DMAs into a buffer already returned to vb2.

The worker cannot take video_lock, so add hw_lock nested inside it and
take it around mode detection, frame start and the STREAMING clear.

Found by static analysis.

Fixes: d2b4387f3bdf ("media: platform: Add Aspeed Video Engine driver")
Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Yifei Gao <gyf161023@gmail.com>
---
Compile-tested only.

 drivers/media/platform/aspeed/aspeed-video.c | 27 +++++++++++++++++++-
 1 file changed, 26 insertions(+), 1 deletion(-)

diff --git a/drivers/media/platform/aspeed/aspeed-video.c b/drivers/media/platform/aspeed/aspeed-video.c
index 95bb3b75d..32dbee9a0 100644
--- a/drivers/media/platform/aspeed/aspeed-video.c
+++ b/drivers/media/platform/aspeed/aspeed-video.c
@@ -287,6 +287,8 @@ struct aspeed_video_perf {
  *
  * version:		holds the version of aspeed SoC
  * res_work:		holds the delayed_work for res-detection if unlock
+ * hw_lock:		serializes mode detection and frame start between
+ *			res_work and the v4l2/vb2 paths
  * buffers:		holds the list of buffer queued from user
  * flags:		holds the state of video
  * sequence:		holds the last number of frame completed
@@ -323,6 +325,7 @@ struct aspeed_video {
 	struct vb2_queue queue;
 	struct video_device vdev;
 	struct mutex video_lock;	/* v4l2 and videobuf2 lock */
+	struct mutex hw_lock;
 
 	struct regmap *scu;
 	struct regmap *gfx;
@@ -1408,6 +1411,8 @@ static void aspeed_video_init_regs(struct aspeed_video *video)
 
 static void aspeed_video_start(struct aspeed_video *video)
 {
+	mutex_lock(&video->hw_lock);
+
 	aspeed_video_on(video);
 
 	aspeed_video_init_regs(video);
@@ -1417,6 +1422,8 @@ static void aspeed_video_start(struct aspeed_video *video)
 
 	/* Set timings since the device is being opened for the first time */
 	aspeed_video_update_timings(video, &video->detected_timings);
+
+	mutex_unlock(&video->hw_lock);
 }
 
 static void aspeed_video_stop(struct aspeed_video *video)
@@ -1546,6 +1553,8 @@ static int aspeed_video_set_input(struct file *file, void *fh, unsigned int i)
 		return -EINVAL;
 	}
 
+	mutex_lock(&video->hw_lock);
+
 	video->input = i;
 
 	if (video->version == 6) {
@@ -1565,6 +1574,8 @@ static int aspeed_video_set_input(struct file *file, void *fh, unsigned int i)
 	if (!video->v4l2_input_status)
 		aspeed_video_update_timings(video, &video->detected_timings);
 
+	mutex_unlock(&video->hw_lock);
+
 	return 0;
 }
 
@@ -1846,6 +1857,8 @@ static void aspeed_video_resolution_work(struct work_struct *work)
 	struct aspeed_video *video = container_of(dwork, struct aspeed_video,
 						  res_work);
 
+	mutex_lock(&video->hw_lock);
+
 	aspeed_video_on(video);
 
 	/* Exit early in case no clients remain */
@@ -1873,6 +1886,8 @@ static void aspeed_video_resolution_work(struct work_struct *work)
 	}
 
 done:
+	mutex_unlock(&video->hw_lock);
+
 	clear_bit(VIDEO_RES_CHANGE, &video->flags);
 	wake_up_interruptible_all(&video->wait);
 }
@@ -1966,9 +1981,10 @@ static int aspeed_video_start_streaming(struct vb2_queue *q,
 	video->perf.duration_max = 0;
 	video->perf.duration_min = 0xffffffff;
 
+	mutex_lock(&video->hw_lock);
 	aspeed_video_update_regs(video);
-
 	rc = aspeed_video_start_frame(video);
+	mutex_unlock(&video->hw_lock);
 	if (rc) {
 		aspeed_video_bufs_done(video, VB2_BUF_STATE_QUEUED);
 		return rc;
@@ -1983,7 +1999,9 @@ static void aspeed_video_stop_streaming(struct vb2_queue *q)
 	int rc;
 	struct aspeed_video *video = vb2_get_drv_priv(q);
 
+	mutex_lock(&video->hw_lock);
 	clear_bit(VIDEO_STREAMING, &video->flags);
+	mutex_unlock(&video->hw_lock);
 
 	rc = wait_event_timeout(video->wait,
 				!test_bit(VIDEO_FRAME_INPRG, &video->flags),
@@ -1995,11 +2013,15 @@ static void aspeed_video_stop_streaming(struct vb2_queue *q)
 		 * Need to force stop any DMA and try and get HW into a good
 		 * state for future calls to start streaming again.
 		 */
+		mutex_lock(&video->hw_lock);
+
 		aspeed_video_reset(video);
 
 		aspeed_video_init_regs(video);
 
 		aspeed_video_get_resolution(video);
+
+		mutex_unlock(&video->hw_lock);
 	}
 
 	aspeed_video_bufs_done(video, VB2_BUF_STATE_ERROR);
@@ -2018,9 +2040,11 @@ static void aspeed_video_buf_queue(struct vb2_buffer *vb)
 	list_add_tail(&avb->link, &video->buffers);
 	spin_unlock_irqrestore(&video->lock, flags);
 
+	mutex_lock(&video->hw_lock);
 	if (test_bit(VIDEO_STREAMING, &video->flags) &&
 	    !test_bit(VIDEO_FRAME_INPRG, &video->flags) && empty)
 		aspeed_video_start_frame(video);
+	mutex_unlock(&video->hw_lock);
 }
 
 static const struct vb2_ops aspeed_video_vb2_ops = {
@@ -2331,6 +2355,7 @@ static int aspeed_video_probe(struct platform_device *pdev)
 	video->dev = &pdev->dev;
 	spin_lock_init(&video->lock);
 	mutex_init(&video->video_lock);
+	mutex_init(&video->hw_lock);
 	init_waitqueue_head(&video->wait);
 	INIT_DELAYED_WORK(&video->res_work, aspeed_video_resolution_work);
 	INIT_LIST_HEAD(&video->buffers);
-- 
2.34.1


