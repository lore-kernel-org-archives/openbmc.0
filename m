Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB56D606A31A
	for <openbmc@archiver.kernel.org>; Sat, 12 Dec 2026 00:15:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=Q+ludMrK
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jmRl91KhBz3bY7;
	Sat, 12 Dec 2026 11:14:29 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=199.89.1.14
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797034468;
	cv=none; b=fG52Cy1VjR/GMZWsCfyE/O8mXqSdheQXqdaroe4niyjVFDX5goEhL0ll6+SkYnLN3fpQ1ce52GaqvUTyjKzSaYPQp+pKMj0RwgZzTLQF/NtBuQO88av8xAGTR3lzUpmZnFfvQrdpR6Nr6GaWothVdMPrtoGtKsk7didX7IzB+1uO+wA0/S9yZn0/UTWQK1hGne9sJXTPLCiWNyIEiBl9b5U+UaRQ6Tf7hsGNO5a4hNZR0sRb3o1ps4AXOhnp2cCZPyQkwAAbTen9yzEPJe/PKwLkZtFgDSqFxpn6sKkbS7ND4gqlHSbnKzNFvUgYWaotCqcKDg7kXidDAdkrjTzVFQ==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797034468; c=relaxed/relaxed;
	bh=FBYxtatQ6TihEJFuEtQ68DurTjDthF4bVjvFwGO6Qx4=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=aNQwA5z+RkK0tR5Dcf7Gc+YxMkdJWiuwYyZl80AO39FCTyG1bxNB7v/PwP9E/K3tgInIPxv0VhpOF26LZkotMZgEq4t+dto4OXB0kLv6XMU2UkUYWLtPX+gTzpCWYw002zaRXk2zcMyiOP4ZQ1/xHcGYNDuRKEPTtHJB8kXFa1xswy0IEScyO/ULDCva/RPbMIujmOzo9TEr32WLaqX+JIgdoXfqMK9Vb/IMhITw5zi4QGtiuLhjgRyCAyakOes0qCZKghsy2ysRdD9quLZvZB8lzJheNqkJPRS8m8D1kUY6NMDd3AVOeu9Sbvq4dem6ejJ9bjf7sJ9qwhNdGPCyeQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=reject dis=none) header.from=acm.org; dkim=pass (2048-bit key; unprotected) header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=Q+ludMrK; dkim-atps=neutral; spf=pass (client-ip=199.89.1.14; helo=011.lax.mailroute.net; envelope-from=bvanassche@acm.org; receiver=lists.ozlabs.org) smtp.mailfrom=acm.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=reject dis=none) header.from=acm.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=Q+ludMrK;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=acm.org (client-ip=199.89.1.14; helo=011.lax.mailroute.net; envelope-from=bvanassche@acm.org; receiver=lists.ozlabs.org)
Received: from 011.lax.mailroute.net (011.lax.mailroute.net [199.89.1.14])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jmRl827FDz3bQm
	for <openbmc@lists.ozlabs.org>; Sat, 12 Dec 2026 11:14:28 +1100 (AEDT)
Received: from localhost (localhost [127.0.0.1])
	by 011.lax.mailroute.net (Postfix) with ESMTP id 4jmRl65km8z1XMlXK;
	Sat, 12 Dec 2026 00:14:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=acm.org; h=
	content-transfer-encoding:mime-version:references:in-reply-to
	:x-mailer:message-id:date:date:subject:subject:from:from
	:received:received; s=mr01; t=1797034463; x=1799626464; bh=FBYxt
	atQ6TihEJFuEtQ68DurTjDthF4bVjvFwGO6Qx4=; b=Q+ludMrK+Bt2ep0CChcxS
	0R0ikE06Lz8BbwtYxN0joA/gUiVGqkzYywadyD4x0syoGXkOBJEZ62liErSc2WlI
	Pb6ETwEJ71uputsBGgWRNDQudxFc0Y5SRbgVAsF7vDZbhVh4YlND9u0TCNY+pl4U
	DiOatVqvxN0Qa8hU9gjrVn/qoCv8SQ2dO0+XuQX2KzmT1ZgzfDeblvnh47lrtaxO
	y58TACu94fmTj5qT3ubVFwP7Az/M0YiV0c1CA0SIaMpSBIZeuHDtq2QR0mmWhH9z
	HexHIo34z7dcCHyOrSXAUxuPgxeaazyQiC8e+thTRFoY6Jkom3MktM0/mzsaIewO
	g==
X-Virus-Scanned: by MailRoute
Received: from 011.lax.mailroute.net ([127.0.0.1])
 by localhost (011.lax [127.0.0.1]) (mroute_mailscanner, port 10029) with LMTP
 id d3lDgsivnRlo; Sat, 12 Dec 2026 00:14:23 +0000 (UTC)
Received: from bvanassche.c.googlers.com.com (57.237.82.34.bc.googleusercontent.com [34.82.237.57])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: bvanassche@acm.org)
	by 011.lax.mailroute.net (Postfix) with ESMTPSA id 4jmRl01jzdz1XMfrq;
	Sat, 12 Dec 2026 00:14:20 +0000 (UTC)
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
Subject: [PATCH 05/23] hwmon: (npcm750-pwm-fan) Set cooling device fields before registration
Date: Fri, 11 Dec 2026 16:13:46 -0800
Message-ID: <0a500e066737900c0b89bbdd307dcd9dd1d385b7.1797034230.git.bvanassche@acm.org>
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

npcm7xx_create_pwm_cooling() assigns cdev->data and cdev->pwm_port after
calling devm_thermal_of_child_cooling_device_register(). Because the
thermal core can invoke cooling callbacks such as
npcm7xx_pwm_cz_set_cur_state() immediately upon registration, those
callbacks can dereference a NULL cdev->data pointer.

Initialize cdev->data and cdev->pwm_port before registering the thermal
cooling device.

The bug was found by code inspection and has not been reproduced.

Fixes: f1fd4a4db777 ("hwmon: Add NPCM7xx PWM and Fan driver")
Signed-off-by: Bart Van Assche <bvanassche@acm.org>
---
 drivers/hwmon/npcm750-pwm-fan.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/drivers/hwmon/npcm750-pwm-fan.c b/drivers/hwmon/npcm750-pwm-=
fan.c
index 3c7c472eb568..a01933018936 100644
--- a/drivers/hwmon/npcm750-pwm-fan.c
+++ b/drivers/hwmon/npcm750-pwm-fan.c
@@ -871,6 +871,9 @@ static int npcm7xx_create_pwm_cooling(struct device *=
dev,
 	snprintf(cdev->name, THERMAL_NAME_LENGTH, "%pOFn%d", child,
 		 pwm_port);
=20
+	cdev->data =3D data;
+	cdev->pwm_port =3D pwm_port;
+
 	cdev->tcdev =3D devm_thermal_of_child_cooling_device_register(dev, chil=
d,
 								    cdev->name,
 								    cdev,
@@ -878,9 +881,6 @@ static int npcm7xx_create_pwm_cooling(struct device *=
dev,
 	if (IS_ERR(cdev->tcdev))
 		return PTR_ERR(cdev->tcdev);
=20
-	cdev->data =3D data;
-	cdev->pwm_port =3D pwm_port;
-
 	data->cdev[pwm_port] =3D cdev;
=20
 	return 0;

