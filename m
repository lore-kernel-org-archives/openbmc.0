Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9AACB606A31D
	for <openbmc@archiver.kernel.org>; Mon, 14 Dec 2026 22:40:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=FejPGgf1
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jpFTt6F6rz3c7d;
	Tue, 15 Dec 2026 09:39:14 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=199.89.1.16
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797287954;
	cv=none; b=oSvvCAilPqs+muDp4X7F2Ytgyc2uLpHbd0QoS/655o9Kaa4j2tAdJ2CI8jGXg3MTWGGDryL/AJQ4SBKFnhHkg9FrWkDrCHfJQapR0NCollSDBZ0P3Y6+2fiSQcOnKnMr+mHAZWRIe30UvRM4F0FNoxD9Mbw+/IR4I5GDHwKN41rZz/MSon8MqTed/aMtwtyDuazm6rueX66LRQZ9Zxc3jinTF4TUitv+FAY3v9vDci/LzVOPEbo92DTfmQJdIJ51Mz+z4uCNBt1rrsQY9g2p0U15v86PCwHsLf/qSadI7XI2SxkdsXOQDtwDZRKD+gjHR/yzmlP5Gei2/wUvoFH5CQ==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797287954; c=relaxed/relaxed;
	bh=53wU/79+RXJdWW3DD8pdGzDUDByQyWysNbiT2RFiJYU=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=LDBPrxjXi6St37caYrrsV81cOtnQ0enZfJ1LJ2licwqM/Ugvq0Yj7AsfThUEPcM7usgsjh/ZoLKtpEeawDMN9uata8BfxhpzWLt7BjNUZRc2jp3gKTYfbSSw0O5cCvTf9OgvMjenqm1mrddSZ3bWmnT5Bkc5on2qxmJ5CJ7BWe8KXcXvhN8QhCPj+ZK933r1mcRcQXD37fs1xgB5N0gfQ/MnaDguKgjm/Y590tKZqVqDgDo+A8taW1OQQ9yzuar7gjvHElwWF4A9yjUDXWu7H9vc3OVmryydVxE+6YGUbEwiuHXITKvMcHYI1ejuRy/l4c8gT2yIOEaSlmC3Ev/uDw==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=reject dis=none) header.from=acm.org; dkim=pass (2048-bit key; unprotected) header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=FejPGgf1; dkim-atps=neutral; spf=pass (client-ip=199.89.1.16; helo=013.lax.mailroute.net; envelope-from=bvanassche@acm.org; receiver=lists.ozlabs.org) smtp.mailfrom=acm.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=reject dis=none) header.from=acm.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=FejPGgf1;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=acm.org (client-ip=199.89.1.16; helo=013.lax.mailroute.net; envelope-from=bvanassche@acm.org; receiver=lists.ozlabs.org)
Received: from 013.lax.mailroute.net (013.lax.mailroute.net [199.89.1.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jpFTt0Vnhz3c91
	for <openbmc@lists.ozlabs.org>; Tue, 15 Dec 2026 09:39:14 +1100 (AEDT)
Received: from localhost (localhost [127.0.0.1])
	by 013.lax.mailroute.net (Postfix) with ESMTP id 4jpFNT10kczlfhPT;
	Mon, 14 Dec 2026 22:34:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=acm.org; h=
	content-transfer-encoding:mime-version:references:in-reply-to
	:x-mailer:message-id:date:date:subject:subject:from:from
	:received:received; s=mr01; t=1797287669; x=1799879670; bh=53wU/
	79+RXJdWW3DD8pdGzDUDByQyWysNbiT2RFiJYU=; b=FejPGgf1HkXE378xgQL3h
	kyIL5CcgLfV/TpmZCCHFTvDy8uRfFufcK9AS8s0yl1ijVv7Ip+m5zRYOnOqHijlA
	rS48CniVOkSlVfle1Fx45oHEi9AsJxxFXFB02HjCIQTvvwqrh/LEw6PLA/tZrpjt
	KSXkwt96Au+GGZGl8Njxb/X23ESz8CsJ9Qzvkp6aoaU9OmztXqy5u1GDryZFvzX2
	g0YWNlgJUgW139V9QJpnmOX149M2qIZED5toE/g7U6wgHkE3Uixq7UyE03p4X9TW
	xd/zdgPssazAg17rUUjYnDR1ZQwgn260SokUeJfVAhi7lyBzPFT5kd3uE8dfVG1s
	A==
X-Virus-Scanned: by MailRoute
Received: from 013.lax.mailroute.net ([127.0.0.1])
 by localhost (013.lax [127.0.0.1]) (mroute_mailscanner, port 10029) with LMTP
 id NOovQrdxLPfS; Mon, 14 Dec 2026 22:34:29 +0000 (UTC)
Received: from bvanassche.c.googlers.com.com (57.237.82.34.bc.googleusercontent.com [34.82.237.57])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: bvanassche@acm.org)
	by 013.lax.mailroute.net (Postfix) with ESMTPSA id 4jpFNN64CGzlfvpq;
	Mon, 14 Dec 2026 22:34:28 +0000 (UTC)
From: Bart Van Assche <bvanassche@acm.org>
To: Guenter Roeck <linux@roeck-us.net>
Cc: linux-hwmon@vger.kernel.org,
	Andrew Jeffery <andrew@codeconstruct.com.au>,
	Avi Fishman <avifishman70@gmail.com>,
	Tomer Maimon <tmaimon77@gmail.com>,
	Tali Perry <tali.perry1@gmail.com>,
	Patrick Venture <venture@google.com>,
	Nancy Yuen <yuenn@google.com>,
	Benjamin Fair <benjaminfair@google.com>,
	openbmc@lists.ozlabs.org,
	Bart Van Assche <bvanassche@acm.org>
Subject: [PATCH v2 22/23] hwmon: (npcm750-pwm-fan) Add lock context annotations
Date: Mon, 14 Dec 2026 14:34:03 -0800
Message-ID: <ef5d424bf3a8c691a6e9dee007309298931a59aa.1797287344.git.bvanassche@acm.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
In-Reply-To: <cover.1797287344.git.bvanassche@acm.org>
References: <cover.1797287344.git.bvanassche@acm.org>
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
Content-Transfer-Encoding: quoted-printable
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Annotate struct npcm7xx_fan_module.dev with __guarded_by(&lock), annotate
npcm7xx_fan_compute() and npcm7xx_check_cmp() with
__must_hold(&data->fan_module[fan].lock), and move the per-module
spinlock initialization into npcm7xx_fan_init() using
scoped_guard(spinlock_init, ...) so compiler context analysis can verify
all accesses and initializations of the per-module fan state.

Signed-off-by: Bart Van Assche <bvanassche@acm.org>
---
 drivers/hwmon/npcm750-pwm-fan.c | 19 +++++++++++--------
 1 file changed, 11 insertions(+), 8 deletions(-)

diff --git a/drivers/hwmon/npcm750-pwm-fan.c b/drivers/hwmon/npcm750-pwm-=
fan.c
index 957d93bdfdf7..db5494f66412 100644
--- a/drivers/hwmon/npcm750-pwm-fan.c
+++ b/drivers/hwmon/npcm750-pwm-fan.c
@@ -168,7 +168,8 @@ struct npcm7xx_fan_module {
 	/* serializes @dev and fan tach register updates */
 	spinlock_t lock;
 	u8 module;
-	struct npcm7xx_fan_dev dev[NPCM7XX_FAN_MAX_CHN_NUM_IN_A_MODULE];
+	struct npcm7xx_fan_dev dev[NPCM7XX_FAN_MAX_CHN_NUM_IN_A_MODULE]
+		__guarded_by(&lock);
 };
=20
 struct npcm7xx_cooling_device {
@@ -357,6 +358,7 @@ static void npcm7xx_fan_cleanup(void *timer)
 static inline void npcm7xx_fan_compute(struct npcm7xx_pwm_fan_data *data=
,
 				       u8 fan, u8 cmp, u8 flag_int,
 				       u8 flag_mode, u8 flag_clear)
+	__must_hold(&data->fan_module[fan].lock)
 {
 	u8  reg_int;
 	u8  reg_mode;
@@ -417,6 +419,7 @@ static inline void npcm7xx_fan_compute(struct npcm7xx=
_pwm_fan_data *data,
=20
 static inline void npcm7xx_check_cmp(struct npcm7xx_pwm_fan_data *data,
 				     u8 fan, u8 cmp, u8 flag)
+	__must_hold(&data->fan_module[fan].lock)
 {
 	u8 reg_int;
 	u8 reg_mode;
@@ -763,11 +766,13 @@ static void npcm7xx_fan_init(struct npcm7xx_pwm_fan=
_data *data)
 		iowrite8(NPCM7XX_FAN_TINASEL_FANIN_DEFAULT,
 			 NPCM7XX_FAN_REG_TINBSEL(data->fan_base, md));
=20
-		for (i =3D 0; i < NPCM7XX_FAN_MAX_CHN_NUM_IN_A_MODULE; i++) {
-			data->fan_module[md].dev[i].fan_st_flg =3D FAN_DISABLE;
-			data->fan_module[md].dev[i].fan_pls_per_rev =3D
-				NPCM7XX_FAN_DEFAULT_PULSE_PER_REVOLUTION;
-			data->fan_module[md].dev[i].fan_cnt =3D 0;
+		scoped_guard(spinlock_init, &data->fan_module[md].lock) {
+			for (i =3D 0; i < NPCM7XX_FAN_MAX_CHN_NUM_IN_A_MODULE; i++) {
+				data->fan_module[md].dev[i].fan_st_flg =3D FAN_DISABLE;
+				data->fan_module[md].dev[i].fan_pls_per_rev =3D
+					NPCM7XX_FAN_DEFAULT_PULSE_PER_REVOLUTION;
+				data->fan_module[md].dev[i].fan_cnt =3D 0;
+			}
 		}
 	}
=20
@@ -1076,8 +1081,6 @@ static int npcm7xx_pwm_fan_probe(struct platform_de=
vice *pdev)
 		const char *name;
 		int irq;
=20
-		spin_lock_init(&data->fan_module[i].lock);
-
 		irq =3D platform_get_irq(pdev, i);
 		if (irq < 0)
 			return irq;

