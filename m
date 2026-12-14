Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B20E6606A31D
	for <openbmc@archiver.kernel.org>; Mon, 14 Dec 2026 22:40:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=fGcohX12
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jpFTw1cndz3cB1;
	Tue, 15 Dec 2026 09:39:16 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=199.89.1.16
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797287955;
	cv=none; b=CZfiGpNaPTju0oHfjYJ15O1HdwKguSLZbiPo+88WzsZ0oRKKfe5AnWsDBw5YZm2m/cRp4Vmz+y3EnoHcWSVF3K4AV32HknLhKd/EnXtUlbWfl8SjSx4tg8oW3hUneQM50UWGe9F7eDmWtqJNacUW0sm0dvX7Pr1K7Xc+dCY1hcnTbWIj3Qk1pZng/igWMYt93bZwykMw6N5uv7dfao5ErHnuolycp85S8uOcJnq9rQiXos8Y5Ifq/8tAt8U6y5skjcDvWl5CKZ1dMrQKAQp7PVg8TU62L8V8cjhrDdo9huHo5jFJ6RS6IkE+4y6J3N593VcKoc2JruKjlE2tFpaL9A==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797287955; c=relaxed/relaxed;
	bh=MjNHirMzrKQwwpJLkUSnHBBva3NneAACWpYYL6Z+zes=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=jzgniNRKfxZY+kv9/fxOm7LmxSftAz2iNAL3JPAvNdvcYwFnSDy+H39WzPNbTQwsDobSowSohKYGmST4QS63MQbr3e4P1WOcoNZDdsySbsuvvtOiXuvdMltSQhLqYrQ9ZxinzkEHHST7qIDN2U16JCxmegL0L+KSUgLN5OpULHCUdoPksBRo/OZPZESxk8MT4fTl8AXvV9LLL6XII+PcBkAlcr65b2f1GXseIfx4S8MPAo33ghsxPIyCY4hPr/aP0cvKwh/d3MoRz8DHPB3vth5u76jmFPVoZ+zDcKaKOuMh7Z92QF7vdKD0d9TEWf8EjoyLtt9SFP6mFDEGT4pTFw==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=reject dis=none) header.from=acm.org; dkim=pass (2048-bit key; unprotected) header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=fGcohX12; dkim-atps=neutral; spf=pass (client-ip=199.89.1.16; helo=013.lax.mailroute.net; envelope-from=bvanassche@acm.org; receiver=lists.ozlabs.org) smtp.mailfrom=acm.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=reject dis=none) header.from=acm.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=fGcohX12;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=acm.org (client-ip=199.89.1.16; helo=013.lax.mailroute.net; envelope-from=bvanassche@acm.org; receiver=lists.ozlabs.org)
Received: from 013.lax.mailroute.net (013.lax.mailroute.net [199.89.1.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jpFTv3q2vz3c91
	for <openbmc@lists.ozlabs.org>; Tue, 15 Dec 2026 09:39:15 +1100 (AEDT)
Received: from localhost (localhost [127.0.0.1])
	by 013.lax.mailroute.net (Postfix) with ESMTP id 4jpFNR4C6rzlfvq2;
	Mon, 14 Dec 2026 22:34:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=acm.org; h=
	content-transfer-encoding:mime-version:references:in-reply-to
	:x-mailer:message-id:date:date:subject:subject:from:from
	:received:received; s=mr01; t=1797287668; x=1799879669; bh=MjNHi
	rMzrKQwwpJLkUSnHBBva3NneAACWpYYL6Z+zes=; b=fGcohX12+B/q3djTxAK4F
	BoPyUdghNAjnIP9aD19dSMX1Nq0XvvH0xAQIVn/CThDUaIEh7AFy/Cfp/MtNku3N
	Gyk5ApN7yzj4QYZQoUkmO52hNcZg2MAfUG6WCD5MdV9G+f9mZrtKzCPVl7T6kU6G
	AVOD92Jinz7QYg8KGFIymcD/VWIoR2xgbAcAsh2djU3rNBhSyx0eDg53NBQ+sLkG
	0uIvgxLWbEzKhd+mgij2g0ERzmrGs8uQt7NRo5Bw2wCayNMH+Gco80Gvz1rPDvbU
	QFW7pm8dr6Y8aojy8S5ryOdJLviditYut4CpGb5LKmsScwbYp6x5eYFNNRwpZR0/
	w==
X-Virus-Scanned: by MailRoute
Received: from 013.lax.mailroute.net ([127.0.0.1])
 by localhost (013.lax [127.0.0.1]) (mroute_mailscanner, port 10029) with LMTP
 id cKPOW0y59K4c; Mon, 14 Dec 2026 22:34:28 +0000 (UTC)
Received: from bvanassche.c.googlers.com.com (57.237.82.34.bc.googleusercontent.com [34.82.237.57])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: bvanassche@acm.org)
	by 013.lax.mailroute.net (Postfix) with ESMTPSA id 4jpFNM3FvCzlfl5t;
	Mon, 14 Dec 2026 22:34:27 +0000 (UTC)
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
Subject: [PATCH v2 20/23] hwmon: (npcm750-pwm-fan) Fix identifier typos
Date: Mon, 14 Dec 2026 14:34:01 -0800
Message-ID: <ceb4b6ca87b3bb2197ee89885fefaa573e937455.1797287344.git.bvanassche@acm.org>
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

Rename misspelled identifiers PWN_CNT_DEFAULT, pmw_ch,
npxm7xx_hwmon_info, and npxm8xx_hwmon_info to PWM_CNT_DEFAULT, pwm_ch,
npcm7xx_hwmon_info, and npcm8xx_hwmon_info. No functional change.

Signed-off-by: Bart Van Assche <bvanassche@acm.org>
---
 drivers/hwmon/npcm750-pwm-fan.c | 16 ++++++++--------
 1 file changed, 8 insertions(+), 8 deletions(-)

diff --git a/drivers/hwmon/npcm750-pwm-fan.c b/drivers/hwmon/npcm750-pwm-=
fan.c
index 50c6bec0a97c..448acd2330de 100644
--- a/drivers/hwmon/npcm750-pwm-fan.c
+++ b/drivers/hwmon/npcm750-pwm-fan.c
@@ -60,7 +60,7 @@
 #define NPCM7XX_PWM_PRESCALE2_DEFAULT_CH3	0x4000
=20
 #define PWM_OUTPUT_FREQ_25KHZ			25000
-#define PWN_CNT_DEFAULT				256
+#define PWM_CNT_DEFAULT				256
 #define MIN_PRESCALE1				2
 #define NPCM7XX_PWM_PRESCALE_SHIFT_CH01		8
=20
@@ -493,13 +493,13 @@ static int npcm7xx_read_pwm(struct device *dev, u32=
 attr, int channel,
 			    long *val)
 {
 	struct npcm7xx_pwm_fan_data *data =3D dev_get_drvdata(dev);
-	u32 pmw_ch =3D (channel % NPCM7XX_PWM_MAX_CHN_NUM_IN_A_MODULE);
+	u32 pwm_ch =3D (channel % NPCM7XX_PWM_MAX_CHN_NUM_IN_A_MODULE);
 	u32 module =3D (channel / NPCM7XX_PWM_MAX_CHN_NUM_IN_A_MODULE);
=20
 	switch (attr) {
 	case hwmon_pwm_input:
 		*val =3D ioread32
-			(NPCM7XX_PWM_REG_CMRx(data->pwm_base, module, pmw_ch));
+			(NPCM7XX_PWM_REG_CMRx(data->pwm_base, module, pwm_ch));
 		return 0;
 	default:
 		return -EOPNOTSUPP;
@@ -665,11 +665,11 @@ static const struct hwmon_chip_info npcm7xx_chip_in=
fo =3D {
 	.info =3D npcm7xx_info,
 };
=20
-static const struct npcm_hwmon_info npxm7xx_hwmon_info =3D {
+static const struct npcm_hwmon_info npcm7xx_hwmon_info =3D {
 	.pwm_max_channel =3D 8,
 };
=20
-static const struct npcm_hwmon_info npxm8xx_hwmon_info =3D {
+static const struct npcm_hwmon_info npcm8xx_hwmon_info =3D {
 	.pwm_max_channel =3D 12,
 };
=20
@@ -682,7 +682,7 @@ static u32 npcm7xx_pwm_init(struct npcm7xx_pwm_fan_da=
ta *data)
 	pwm_clk_freq =3D clk_get_rate(data->pwm_clk);
=20
 	/* Adjust NPCM7xx PWMs output frequency to ~25Khz */
-	output_freq =3D pwm_clk_freq / PWN_CNT_DEFAULT;
+	output_freq =3D pwm_clk_freq / PWM_CNT_DEFAULT;
 	prescale_val =3D DIV_ROUND_CLOSEST(output_freq, PWM_OUTPUT_FREQ_25KHZ);
=20
 	/* If prescale_val =3D 0, then the prescale output clock is stopped */
@@ -1135,8 +1135,8 @@ static int npcm7xx_pwm_fan_probe(struct platform_de=
vice *pdev)
 }
=20
 static const struct of_device_id of_pwm_fan_match_table[] =3D {
-	{ .compatible =3D "nuvoton,npcm750-pwm-fan", .data =3D &npxm7xx_hwmon_i=
nfo},
-	{ .compatible =3D "nuvoton,npcm845-pwm-fan", .data =3D &npxm8xx_hwmon_i=
nfo},
+	{ .compatible =3D "nuvoton,npcm750-pwm-fan", .data =3D &npcm7xx_hwmon_i=
nfo},
+	{ .compatible =3D "nuvoton,npcm845-pwm-fan", .data =3D &npcm8xx_hwmon_i=
nfo},
 	{},
 };
 MODULE_DEVICE_TABLE(of, of_pwm_fan_match_table);

