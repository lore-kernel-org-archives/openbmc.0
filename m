Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C426D606A31A
	for <openbmc@archiver.kernel.org>; Sat, 12 Dec 2026 00:25:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=0frypb+o
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jmRzX4F1Bz3c00;
	Sat, 12 Dec 2026 11:25:12 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=199.89.1.14
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797035112;
	cv=none; b=W4vuuF2UzrKFayMe7BSwQqWi2kOAjdV8+R5TpuA5z+El5hW2EtuXawf7k+qwJkJMuarBlDiKlDdxv6JZWoQ/ZrTPCk57OVXiw0CmOi8Vxhuob5ujwfyxxn5r63nPKy84dlxiXmjnbtOjiLh4w5Wx6PjtaZdhHOf4BmkLt/Ycov5UYh7PWJoOR47OqSiE8XTbnPQG/Ik+JOzumUYzmsm7oQmPYuKCU6w4Pd21oeuKIpADhWZOoFHW8n8OOlbP83Fgcwa/f1oZt7tuuqbFNYPR+M/wiMe+TjxDBeEcy4RX1GFx5x+BKArGsR6lwbcq/gWX9Sjy2TihsE636hNWzFSTYA==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797035112; c=relaxed/relaxed;
	bh=Wt82Xi30UqLdjhvZnUO4TKjPEyf+d++c8PpErSS0Scs=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=AwZz0ldaLT2IdOOKlvAD0iuptJDr2iqAfJt4XiVAuHSJLP6zFZXH54xq/ld2vgCCPmJ1KCL2u3rzqUionPZp4vfSJjwRbbNvafXJVtwMemQal1D83VF2j9osMIJDhf2gChvN1Hcg1x5W5cfr1WCzvk7fCY/tLEb2r0XGjwmhQ9QxjNgS4XGtNEQL3IvTFCOc7hhZwNkcrkinZEjn5Ksab8tQ4+yDuD0bA1uPpxIuVVwgkQ66ir8DJwmWLrhmnVj/C5XsmTgu0XWbwvKp/Ycd/68hy8pqKftoWHftnKb0gZ6+NyvoIGQZBoZ97aD95+Sbv8ugCpr0KcK2t7vVUw43Yw==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=reject dis=none) header.from=acm.org; dkim=pass (2048-bit key; unprotected) header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=0frypb+o; dkim-atps=neutral; spf=pass (client-ip=199.89.1.14; helo=011.lax.mailroute.net; envelope-from=bvanassche@acm.org; receiver=lists.ozlabs.org) smtp.mailfrom=acm.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=reject dis=none) header.from=acm.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=0frypb+o;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=acm.org (client-ip=199.89.1.14; helo=011.lax.mailroute.net; envelope-from=bvanassche@acm.org; receiver=lists.ozlabs.org)
Received: from 011.lax.mailroute.net (011.lax.mailroute.net [199.89.1.14])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jmRzW3zYMz3blr
	for <openbmc@lists.ozlabs.org>; Sat, 12 Dec 2026 11:25:11 +1100 (AEDT)
Received: from localhost (localhost [127.0.0.1])
	by 011.lax.mailroute.net (Postfix) with ESMTP id 4jmRlG4RGJz1XMlX7;
	Sat, 12 Dec 2026 00:14:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=acm.org; h=
	content-transfer-encoding:mime-version:references:in-reply-to
	:x-mailer:message-id:date:date:subject:subject:from:from
	:received:received; s=mr01; t=1797034470; x=1799626471; bh=Wt82X
	i30UqLdjhvZnUO4TKjPEyf+d++c8PpErSS0Scs=; b=0frypb+oBF4D8DDJEqwCh
	7pn0T96qnEb1nP4+M0QBb7v+I9TpD51NYyG+hMnmimdEIArAqs408L0MdfBG1CzB
	yt2L1X9A8Y+9QnPp2sw/6Yz91hrKx6K6PGZVtFfX3YFibamGR3TXoleYKihIFhDL
	AsjCFUgkAg9EZRKjxSnapFCspl/l7eaBFXUDVCpMa5MihfYxA40eOa9oanBUZ0Ws
	uz28I8X91PsiGjX1unn4ojkcbObTF73vrmQwUXopL8gNROt77jNGBSh9rZ52bkwH
	smyJHnnmYS2XGU0zk7ZM+MZJ4UnnD7ChT1YBdlxCyLNFUMrX6X2gh0T5BiX0h2x0
	w==
X-Virus-Scanned: by MailRoute
Received: from 011.lax.mailroute.net ([127.0.0.1])
 by localhost (011.lax [127.0.0.1]) (mroute_mailscanner, port 10029) with LMTP
 id LxVsg6CTPgN6; Sat, 12 Dec 2026 00:14:30 +0000 (UTC)
Received: from bvanassche.c.googlers.com.com (57.237.82.34.bc.googleusercontent.com [34.82.237.57])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: bvanassche@acm.org)
	by 011.lax.mailroute.net (Postfix) with ESMTPSA id 4jmRl86wt3z1XMlXP;
	Sat, 12 Dec 2026 00:14:28 +0000 (UTC)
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
Subject: [PATCH 22/23] hwmon: (npcm750-pwm-fan) Add lock context annotations
Date: Fri, 11 Dec 2026 16:14:03 -0800
Message-ID: <7d1e02b1a9438238725a4afdee8ca99b08cdf98d.1797034230.git.bvanassche@acm.org>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
In-Reply-To: <a069dd5c4cd061ec1a7b8e5a7380decf3152f0a5.1797034230.git.bvanassche@acm.org>
References: <a069dd5c4cd061ec1a7b8e5a7380decf3152f0a5.1797034230.git.bvanassche@acm.org>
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
index 7f1dbf3f8b87..09a47c5847b0 100644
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
@@ -1073,8 +1078,6 @@ static int npcm7xx_pwm_fan_probe(struct platform_de=
vice *pdev)
 		const char *name;
 		int irq;
=20
-		spin_lock_init(&data->fan_module[i].lock);
-
 		irq =3D platform_get_irq(pdev, i);
 		if (irq < 0)
 			return irq;

