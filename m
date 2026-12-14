Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE5D3606A31F
	for <openbmc@archiver.kernel.org>; Mon, 14 Dec 2026 22:45:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=CFGZ54Fk
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jpFcj1fz3z30Vb;
	Tue, 15 Dec 2026 09:45:09 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=199.89.1.16
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797288308;
	cv=none; b=iHMHVAS0VQHnKxELfzT+YZUWAYEyfdqQWCqqI8zfYiTjl7FPG5NpMoRaaeKzqZfinako9D5g7G2bT3SggUqpKX8q+1i8PF/VvIgi7gumnN0LgkUFq/6GJ2UoVSv6WYWti0atKSuWABX7AG4qtDF4ug/bfddgT78h7soUYzVVPweHY4ej0VNMm+Cvav2kMB1VNcOjxhmnBIIqEFx395k7Cw9ySfkmKhxNZ8bykyfcKHQrgf/BEoqBmbGGrmyoTMDjIJghzW46BT2/xS8fngr5P1WKYtaHVFzuIUHg43LZQF9Gl3WoTHRoKyqvd3JpUcR6ZBphTv1w2CTWpOisn1Uc0A==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797288308; c=relaxed/relaxed;
	bh=HQS2t2Y7MO9XBd7B9InGhKvV6WCqovk2S9FFA9E85s0=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=am9yM7V9fV7ZnUoocIG7jmk9BaxkdLiCRY6CmHNjNJco7p6oRMvp4Q1xvphbbrnNF+M5kGJxg57slxvT2jbVjtULb3PRxWL1uwTDMbAIa4xxcZNQKYQOgeCmPo+I3zeXHwLQOtoXbgCe5TAtntsCbm5dEcsmRFpt3olp5r5NabMlmWPBD2JBew9apXf+SZYNRpdpLUpg9D9JZI583oNxYL8MtHtPjgGO5xxzTOcMrpynfgJ0Eo2aKEMDLvX7JFvz+p0fc45gw27Y/N+DIYUhqce/WpZD8BdaqwkKpfXnJUN09VnFSs1AIWeqEl+W70Pih8RtwPPuqAySGO0V5HK+RQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=reject dis=none) header.from=acm.org; dkim=pass (2048-bit key; unprotected) header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=CFGZ54Fk; dkim-atps=neutral; spf=pass (client-ip=199.89.1.16; helo=013.lax.mailroute.net; envelope-from=bvanassche@acm.org; receiver=lists.ozlabs.org) smtp.mailfrom=acm.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=reject dis=none) header.from=acm.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=CFGZ54Fk;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=acm.org (client-ip=199.89.1.16; helo=013.lax.mailroute.net; envelope-from=bvanassche@acm.org; receiver=lists.ozlabs.org)
Received: from 013.lax.mailroute.net (013.lax.mailroute.net [199.89.1.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jpFcg5mXfz30Pp
	for <openbmc@lists.ozlabs.org>; Tue, 15 Dec 2026 09:45:07 +1100 (AEDT)
Received: from localhost (localhost [127.0.0.1])
	by 013.lax.mailroute.net (Postfix) with ESMTP id 4jpFNP2sVJzlfl5h;
	Mon, 14 Dec 2026 22:34:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=acm.org; h=
	content-transfer-encoding:mime-version:references:in-reply-to
	:x-mailer:message-id:date:date:subject:subject:from:from
	:received:received; s=mr01; t=1797287665; x=1799879666; bh=HQS2t
	2Y7MO9XBd7B9InGhKvV6WCqovk2S9FFA9E85s0=; b=CFGZ54FknmumHyVkS9b4K
	Nym48F2/Dwc2taV61slbepTkuOnaKI0s8mz1LBVbKH5ixy5z0gv5m1bKITRb9YAi
	ThOnNJwskFnQb7hmkv70wVzGa2ZRsDygBKuweFC9zdPUuFdKaoNGMMS4L1l1cvGf
	X2CvHoz5tfu5xuaTC2uVTU1df5H9ooQEjcUrUZhM1kzeUKkokWZJTiWpUfmhBhvK
	M07B3my4YL7Q6LA6O6Y+A4GYVC3vul0TpAdFMv/hEM/xy0lkoFl5Jm4ewQsWr4q1
	8WO+OebjdT9I4TU8PAmR7yCCTo2uqzcKdx0okBBXWrdBqQSpod2WsAVYO7MCLoCz
	Q==
X-Virus-Scanned: by MailRoute
Received: from 013.lax.mailroute.net ([127.0.0.1])
 by localhost (013.lax [127.0.0.1]) (mroute_mailscanner, port 10029) with LMTP
 id 5On-hLRlfHsZ; Mon, 14 Dec 2026 22:34:25 +0000 (UTC)
Received: from bvanassche.c.googlers.com.com (57.237.82.34.bc.googleusercontent.com [34.82.237.57])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: bvanassche@acm.org)
	by 013.lax.mailroute.net (Postfix) with ESMTPSA id 4jpFNK2pHqzlpJ4h;
	Mon, 14 Dec 2026 22:34:25 +0000 (UTC)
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
Subject: [PATCH v2 17/23] hwmon: (npcm750-pwm-fan) Remove unused register and bit macros
Date: Mon, 14 Dec 2026 14:33:58 -0800
Message-ID: <54e9cfe21ff7f3c8ab917168ac68abb668302085.1797287344.git.bvanassche@acm.org>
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
	SPF_PASS,UPPERCASE_50_75,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Drop unused PWM and fan tachometer register and bitfield macro
definitions that trigger -Wunused-macros warnings under W=3D2.

Signed-off-by: Bart Van Assche <bvanassche@acm.org>
---
 drivers/hwmon/npcm750-pwm-fan.c | 19 -------------------
 1 file changed, 19 deletions(-)

diff --git a/drivers/hwmon/npcm750-pwm-fan.c b/drivers/hwmon/npcm750-pwm-=
fan.c
index 30038b5388b4..923e64246834 100644
--- a/drivers/hwmon/npcm750-pwm-fan.c
+++ b/drivers/hwmon/npcm750-pwm-fan.c
@@ -27,10 +27,6 @@
 			(NPCM7XX_PWM_REG_BASE(base, n) + 0x0C + (12 * (ch)))
 #define NPCM7XX_PWM_REG_CMRx(base, n, ch) \
 			(NPCM7XX_PWM_REG_BASE(base, n) + 0x10 + (12 * (ch)))
-#define NPCM7XX_PWM_REG_PDRx(base, n, ch) \
-			(NPCM7XX_PWM_REG_BASE(base, n) + 0x14 + (12 * (ch)))
-#define NPCM7XX_PWM_REG_PIER(base, n)	(NPCM7XX_PWM_REG_BASE(base, n) + 0=
x3C)
-#define NPCM7XX_PWM_REG_PIIR(base, n)	(NPCM7XX_PWM_REG_BASE(base, n) + 0=
x40)
=20
 #define NPCM7XX_PWM_CTRL_CH0_MODE_BIT		BIT(3)
 #define NPCM7XX_PWM_CTRL_CH1_MODE_BIT		BIT(11)
@@ -103,41 +99,26 @@
=20
 #define NPCM7XX_FAN_TMCTRL_TBEN		BIT(6)
 #define NPCM7XX_FAN_TMCTRL_TAEN		BIT(5)
-#define NPCM7XX_FAN_TMCTRL_TBEDG	BIT(4)
-#define NPCM7XX_FAN_TMCTRL_TAEDG	BIT(3)
 #define NPCM7XX_FAN_TMCTRL_MODE_5	BIT(2)
=20
 #define NPCM7XX_FAN_TICLR_CLEAR_ALL	GENMASK(5, 0)
 #define NPCM7XX_FAN_TICLR_TFCLR		BIT(5)
 #define NPCM7XX_FAN_TICLR_TECLR		BIT(4)
-#define NPCM7XX_FAN_TICLR_TDCLR		BIT(3)
-#define NPCM7XX_FAN_TICLR_TCCLR		BIT(2)
 #define NPCM7XX_FAN_TICLR_TBCLR		BIT(1)
 #define NPCM7XX_FAN_TICLR_TACLR		BIT(0)
=20
-#define NPCM7XX_FAN_TIEN_ENABLE_ALL	GENMASK(5, 0)
 #define NPCM7XX_FAN_TIEN_TFIEN		BIT(5)
 #define NPCM7XX_FAN_TIEN_TEIEN		BIT(4)
-#define NPCM7XX_FAN_TIEN_TDIEN		BIT(3)
-#define NPCM7XX_FAN_TIEN_TCIEN		BIT(2)
 #define NPCM7XX_FAN_TIEN_TBIEN		BIT(1)
 #define NPCM7XX_FAN_TIEN_TAIEN		BIT(0)
=20
 #define NPCM7XX_FAN_TICTRL_TFPND	BIT(5)
 #define NPCM7XX_FAN_TICTRL_TEPND	BIT(4)
-#define NPCM7XX_FAN_TICTRL_TDPND	BIT(3)
-#define NPCM7XX_FAN_TICTRL_TCPND	BIT(2)
 #define NPCM7XX_FAN_TICTRL_TBPND	BIT(1)
 #define NPCM7XX_FAN_TICTRL_TAPND	BIT(0)
=20
-#define NPCM7XX_FAN_TCPCFG_HIBEN	BIT(7)
 #define NPCM7XX_FAN_TCPCFG_EQBEN	BIT(6)
-#define NPCM7XX_FAN_TCPCFG_LOBEN	BIT(5)
-#define NPCM7XX_FAN_TCPCFG_CPBSEL	BIT(4)
-#define NPCM7XX_FAN_TCPCFG_HIAEN	BIT(3)
 #define NPCM7XX_FAN_TCPCFG_EQAEN	BIT(2)
-#define NPCM7XX_FAN_TCPCFG_LOAEN	BIT(1)
-#define NPCM7XX_FAN_TCPCFG_CPASEL	BIT(0)
=20
 /* FAN General Definition */
 /* Define the maximum FAN channel number */

