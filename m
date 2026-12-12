Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D300606A31A
	for <openbmc@archiver.kernel.org>; Sat, 12 Dec 2026 00:25:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=gewusHmo
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jmRzX2jt9z3by8;
	Sat, 12 Dec 2026 11:25:12 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=199.89.1.14
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797035111;
	cv=none; b=GGAO6GhM5ywAa3319xBjKo7Vfpi37gJgYK04eUFVVA5WpvjSOtDNurX2y2Gge4EvCNOTI8aTv07FYVukvW0DKgpdJZAIXPFcp91hYGC6cMGLhd4wYZxA72XMFLo47Ck6gj9JkWV0aU2iyR29jRZvLp9h1GGdAfd/2kth7yPLOeexjNr95vBYl35Uv/qrpfx9N/jVx5vF0sOnMmAOSsGdqyCcgyodVIfR3u48xwtyIgUghGZtLJbMVVoFTlac/egkUa9I5s7WguzqoIiKxPW2sYhVTJ2UfrlbqhiJ13aTeAX+h/einoii3dymBitiGipO4Cev3vK8TkWaP+xzNbir8Q==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797035111; c=relaxed/relaxed;
	bh=XbJZLZg63CPegS2urVqsZ0msi1+Hn6jRz5XogLbcsds=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=I+15dGXPe3TAs8PDCfUyAL8ZMdSBfUug6Va0Px+sFT8IVx3fGt3myiMocBW1/p0/g+WEGzVUtg3oB+01lovXjB6BPQV2YT+c5p06ELG1mso7CduieMnExIbyGoT1piJ4O6+xWa2ug+b2WXQFHZ96MbauP+bBoatcX3ltUiZ++5K6FQM3LGgo2CAFh1JqPIwOD9WmCGziv+EI/LKG5I35/8zP7H33wb866bGTKy6OMmCOFyfchqqTDSkdjr7v2OGYaN69wNwqicAcLGLhD6vhQHPlOwxVaNdl+0SP8CId2uWxVXmTsLfL6hIFg9D8e2rVSMn+8XpyasC66nAcBbhejQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=reject dis=none) header.from=acm.org; dkim=pass (2048-bit key; unprotected) header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=gewusHmo; dkim-atps=neutral; spf=pass (client-ip=199.89.1.14; helo=011.lax.mailroute.net; envelope-from=bvanassche@acm.org; receiver=lists.ozlabs.org) smtp.mailfrom=acm.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=reject dis=none) header.from=acm.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=gewusHmo;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=acm.org (client-ip=199.89.1.14; helo=011.lax.mailroute.net; envelope-from=bvanassche@acm.org; receiver=lists.ozlabs.org)
Received: from 011.lax.mailroute.net (011.lax.mailroute.net [199.89.1.14])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jmRzW0tfHz30Vr
	for <openbmc@lists.ozlabs.org>; Sat, 12 Dec 2026 11:25:11 +1100 (AEDT)
Received: from localhost (localhost [127.0.0.1])
	by 011.lax.mailroute.net (Postfix) with ESMTP id 4jmRlF4Gnlz1XMfrp;
	Sat, 12 Dec 2026 00:14:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=acm.org; h=
	content-transfer-encoding:mime-version:references:in-reply-to
	:x-mailer:message-id:date:date:subject:subject:from:from
	:received:received; s=mr01; t=1797034470; x=1799626471; bh=XbJZL
	Zg63CPegS2urVqsZ0msi1+Hn6jRz5XogLbcsds=; b=gewusHmoBAkcH1quN2vPk
	SkSebx9z8ooTIsvLrgohtvNkLtCD4u1FcMepwxDW+7SF3BE4k+LjLNHAB3HXyUSF
	wEB2OYw8cXky+9CWbwj77Fk7R8ORYoqkpHgD4Z/7SihKN1rmN85OKAWpopsL9kMS
	mzznLjo5MFwWdHThkgenkB95+cMuWCZTiUxwjDak4psBcZydEluCEKWUM8M9LpcU
	S1/JLxhurIxbn0rplBIQR0Ac6vPHJh+oBLd7zYKx+rtNRDuF3di6IXQK202Ge/jA
	CGEpVHE4i8NzpvjPjjYGjymqAOxMSv/55LTILVXnUuWvrdgoHuirGj9TVB4ZdiIC
	w==
X-Virus-Scanned: by MailRoute
Received: from 011.lax.mailroute.net ([127.0.0.1])
 by localhost (011.lax [127.0.0.1]) (mroute_mailscanner, port 10029) with LMTP
 id K9gi8Y1Nli5q; Sat, 12 Dec 2026 00:14:30 +0000 (UTC)
Received: from bvanassche.c.googlers.com.com (57.237.82.34.bc.googleusercontent.com [34.82.237.57])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: bvanassche@acm.org)
	by 011.lax.mailroute.net (Postfix) with ESMTPSA id 4jmRl56ShRz1XMlXF;
	Sat, 12 Dec 2026 00:14:25 +0000 (UTC)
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
Subject: [PATCH 16/23] hwmon: (npcm750-pwm-fan) Rename _data parameters to fix -Wshadow
Date: Fri, 11 Dec 2026 16:13:57 -0800
Message-ID: <21fbd1169d7d0ad35349a96469814ef74f23ea2a.1797034230.git.bvanassche@acm.org>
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

Rename the _data parameter in npcm7xx_pwm_is_visible() and
npcm7xx_fan_is_visible() to drvdata to avoid shadowing the global _data
section symbol when building with W=3D2 (-Wshadow).

Signed-off-by: Bart Van Assche <bvanassche@acm.org>
---
 drivers/hwmon/npcm750-pwm-fan.c | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/drivers/hwmon/npcm750-pwm-fan.c b/drivers/hwmon/npcm750-pwm-=
fan.c
index 8b3a46643596..9dec123bd68e 100644
--- a/drivers/hwmon/npcm750-pwm-fan.c
+++ b/drivers/hwmon/npcm750-pwm-fan.c
@@ -545,9 +545,9 @@ static int npcm7xx_write_pwm(struct device *dev, u32 =
attr, int channel,
 	return err;
 }
=20
-static umode_t npcm7xx_pwm_is_visible(const void *_data, u32 attr, int c=
hannel)
+static umode_t npcm7xx_pwm_is_visible(const void *drvdata, u32 attr, int=
 channel)
 {
-	const struct npcm7xx_pwm_fan_data *data =3D _data;
+	const struct npcm7xx_pwm_fan_data *data =3D drvdata;
=20
 	if (!data->pwm_present[channel] || channel >=3D data->info->pwm_max_cha=
nnel)
 		return 0;
@@ -586,9 +586,9 @@ static int npcm7xx_read_fan(struct device *dev, u32 a=
ttr, int channel,
 	}
 }
=20
-static umode_t npcm7xx_fan_is_visible(const void *_data, u32 attr, int c=
hannel)
+static umode_t npcm7xx_fan_is_visible(const void *drvdata, u32 attr, int=
 channel)
 {
-	const struct npcm7xx_pwm_fan_data *data =3D _data;
+	const struct npcm7xx_pwm_fan_data *data =3D drvdata;
=20
 	if (!data->fan_present[channel])
 		return 0;

