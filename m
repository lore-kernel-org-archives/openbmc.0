Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1181B606A333
	for <openbmc@archiver.kernel.org>; Tue, 22 Dec 2026 02:39:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=LOaw6ttn
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jtfT76Lxlz3bSw;
	Tue, 22 Dec 2026 13:38:51 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=192.198.163.5
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797893554;
	cv=none; b=Ap3jYzhn36w0uy1en5ZtNivFBFKavTRpw5IVx+3u/G8jT9hRKKIcAiIS4TSdOw3Hgswj0MHFbBOrzknaUhZ2bRITT0PB6QL4aszJvD0Ku+6v6JdRl6gwNYSWHTrxqwbl4eMdSbpdAVJXgnteu/Xn3DkTkqlpW2+MRGsvDv/o0nLqtt7CNwZLQEgpaF/ifzLWt8wcDQnep7O8fbTMe9ElVQUEoyYWPVivs5JFGuy3BREDa3pA6Htx+oXyAUaSvj1tAJ1PVs/Ixl2+ZkjWSN0XG54z3LDVC7DrleQE8e/JC21syfctL3cNDtaszmhhQZab9GALPrrM4w4WzVRyX4KnQg==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797893554; c=relaxed/relaxed;
	bh=118mTl6w3J3uG5zQNfiFqPWfNpDfMk880QxI9cTP7fE=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type; b=M4pJi9Lf/lBJfQk0axJVAQa5cQWqr9Luorq+GKEoYUu8O+700K/xTGBuK1GQFU7Xg4lPiY3VuMFqWN+KfCp6NKad+hkzfTJA3XRqg2stju7zgff1b4xHQX2ZpeFzJl6VMBPTc0SV7ZRr9GM5OcJuFcDlTJSrTkX9d/TyvXF3fU6+b9P2iCNgNgYW6bwTSiMBslT5LNky/LeCEITQsQ/XYxIt/DlFaNq/wCYTBbwKkuD/dJpTnOjqANrSYAzpBusbG5iVEnv0SMvSDA9TZiBnuL0ZL8i35nC/V+3/ycLQrkSesCIP7IUY+SLYtR0GY1aJ21SjLVGLJD4WyIsbM3r1Vw==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=intel.com; dkim=pass (2048-bit key; unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=LOaw6ttn; dkim-atps=neutral; spf=pass (client-ip=192.198.163.5; helo=mgamail.intel.com; envelope-from=dawid.glazik@intel.com; receiver=lists.ozlabs.org) smtp.mailfrom=intel.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=LOaw6ttn;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=intel.com (client-ip=192.198.163.5; helo=mgamail.intel.com; envelope-from=dawid.glazik@intel.com; receiver=lists.ozlabs.org)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.5])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jtYS12WCqz2yf5
	for <openbmc@lists.ozlabs.org>; Tue, 22 Dec 2026 09:52:33 +1100 (AEDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797893554; x=1829429554;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=Jy0CEdh/7D8SomrLPfZt5kSNQI8ZJAbJBGhtk8dhHT0=;
  b=LOaw6ttns4Nh+VxZlbWjUcZFqHN3hIMCAX4HuT0hyp18jmWBWyTNDcRm
   K5NgmnTNQdxkDM929IBT2YHm4fqfmXuDkHna1YMI087CeFdW+lwti1g0B
   HuSuddBBGssx2vYWha4Y4g0cUut30YKQB7SNn+GggoWrwzm3OCf4PHR2G
   NJn69ACcBXZNJDBy0GcGVINfO7DlIMpl4La7hrZuYb3jm2+Kvt9BrsxC+
   0ceMDFxqneK32RMsY2GPkskDXXvSasHHxHJrScV61cRWPRv1wE2DFfsVE
   JBya/X+sqskgQObHjYa+E5tDGS1B5vpXShsb2wKqlzL3bydkMNHPlRlaT
   g==;
X-CSE-ConnectionGUID: ZrJINWozRRGZwnWh/tZVgA==
X-CSE-MsgGUID: wYx7cdLPSlaggMMKpS1VrQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12003"; a="986218"
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="986218"
Received: from fmviesa009.fm.intel.com ([10.60.135.149])
  by fmvoesa115.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 21 Dec 2026 14:51:29 -0800
X-CSE-ConnectionGUID: Caeb3/C2RT2rBJGkeyiC2g==
X-CSE-MsgGUID: Jd9T1Z6XRsidabI1sPBlow==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="19147204"
Received: from gklab-103a-129.igk.intel.com ([10.91.103.129])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 21 Dec 2026 14:51:28 -0800
From: Dawid Glazik <dawid.glazik@intel.com>
To: openbmc@lists.ozlabs.org
Cc: joel@jms.id.au,
	andrew@codeconstruct.com.au,
	Dawid Glazik <dawid.glazik@linux.intel.com>,
	Guenter Roeck <linux@roeck-us.net>
Subject: [PATCH linux dev-6.18 2/2] hwmon: (pmbus/mp9945) Add support for MP9946
Date: Tue, 22 Dec 2026 00:41:21 +0100
Message-ID: <20261221234121.3260697-3-dawid.glazik@intel.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261221234121.3260697-1-dawid.glazik@intel.com>
References: <20261221234121.3260697-1-dawid.glazik@intel.com>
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
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Dawid Glazik <dawid.glazik@linux.intel.com>

The MP9946 is a 20A single-phase digital step-down converter for
VR14.Cloud. It has the same PMBus register map as the 40A MP9945, so
the existing driver can be used as is.

Add it to the device ID tables and the documentation.

Signed-off-by: Dawid Glazik <dawid.glazik@linux.intel.com>
Link: https://patch.msgid.link/20261208154214.4116969-3-dawid.glazik@linux.intel.com
Signed-off-by: Guenter Roeck <linux@roeck-us.net>
(cherry picked from commit e211070194abd83df1fbd4eb2d582e9a48aba8c6)
---
 Documentation/hwmon/mp9945.rst | 6 +++++-
 drivers/hwmon/pmbus/Kconfig    | 4 ++--
 drivers/hwmon/pmbus/mp9945.c   | 7 +++++--
 3 files changed, 12 insertions(+), 5 deletions(-)

diff --git a/Documentation/hwmon/mp9945.rst b/Documentation/hwmon/mp9945.rst
index f406f96efcf9..4e66cd78d200 100644
--- a/Documentation/hwmon/mp9945.rst
+++ b/Documentation/hwmon/mp9945.rst
@@ -9,6 +9,10 @@ Supported chips:
 
     Prefix: 'mp9945'
 
+  * MPS mp9946
+
+    Prefix: 'mp9946'
+
 Author:
 
 	Cosmo Chou <chou.cosmo@gmail.com>
@@ -17,7 +21,7 @@ Description
 -----------
 
 This driver implements support for Monolithic Power Systems, Inc. (MPS)
-MP9945 Digital Single-phase Controller.
+MP9945 and MP9946 Digital Single-phase Controllers.
 
 Device compliant with:
 
diff --git a/drivers/hwmon/pmbus/Kconfig b/drivers/hwmon/pmbus/Kconfig
index de31f786e7ec..47cbc1c576db 100644
--- a/drivers/hwmon/pmbus/Kconfig
+++ b/drivers/hwmon/pmbus/Kconfig
@@ -499,10 +499,10 @@ config SENSORS_MP9941
 	  be called mp9941.
 
 config SENSORS_MP9945
-	tristate "MPS MP9945"
+	tristate "MPS MP9945, MP9946"
 	help
 	  If you say yes here you get hardware monitoring support for MPS
-	  MP9945.
+	  MP9945 and MP9946.
 
 	  This driver can also be built as a module. If so, the module will
 	  be called mp9945.
diff --git a/drivers/hwmon/pmbus/mp9945.c b/drivers/hwmon/pmbus/mp9945.c
index 34822e0de812..dfc77954fc6d 100644
--- a/drivers/hwmon/pmbus/mp9945.c
+++ b/drivers/hwmon/pmbus/mp9945.c
@@ -1,6 +1,7 @@
 // SPDX-License-Identifier: GPL-2.0-or-later
 /*
- * Hardware monitoring driver for MPS Single-phase Digital VR Controllers(MP9945)
+ * Hardware monitoring driver for MPS Single-phase Digital VR Controllers
+ * (MP9945, MP9946)
  */
 
 #include <linux/bitfield.h>
@@ -216,12 +217,14 @@ static int mp9945_probe(struct i2c_client *client)
 
 static const struct i2c_device_id mp9945_id[] = {
 	{"mp9945"},
+	{"mp9946"},
 	{}
 };
 MODULE_DEVICE_TABLE(i2c, mp9945_id);
 
 static const struct of_device_id __maybe_unused mp9945_of_match[] = {
 	{.compatible = "mps,mp9945"},
+	{.compatible = "mps,mp9946"},
 	{}
 };
 MODULE_DEVICE_TABLE(of, mp9945_of_match);
@@ -238,6 +241,6 @@ static struct i2c_driver mp9945_driver = {
 module_i2c_driver(mp9945_driver);
 
 MODULE_AUTHOR("Cosmo Chou <chou.cosmo@gmail.com>");
-MODULE_DESCRIPTION("PMBus driver for MPS MP9945");
+MODULE_DESCRIPTION("PMBus driver for MPS MP9945 and MP9946");
 MODULE_LICENSE("GPL");
 MODULE_IMPORT_NS("PMBUS");
-- 
2.43.0

---------------------------------------------------------------------
Intel Technology Poland sp. z o.o.
ul. Slowackiego 173 | 80-298 Gdansk | Sad Rejonowy Gdansk Polnoc | VII Wydzial Gospodarczy Krajowego Rejestru Sadowego - KRS 101882 | NIP 957-07-52-316 | Kapital zakladowy 200.000 PLN.
Spolka oswiadcza, ze posiada status duzego przedsiebiorcy w rozumieniu ustawy z dnia 8 marca 2013 r. o przeciwdzialaniu nadmiernym opoznieniom w transakcjach handlowych.

Ta wiadomosc wraz z zalacznikami jest przeznaczona dla okreslonego adresata i moze zawierac informacje poufne. W razie przypadkowego otrzymania tej wiadomosci, prosimy o powiadomienie nadawcy oraz trwale jej usuniecie; jakiekolwiek przegladanie lub rozpowszechnianie jest zabronione.
This e-mail and any attachments may contain confidential material for the sole use of the intended recipient(s). If you are not the intended recipient, please contact the sender and delete all copies; any review or distribution by others is strictly prohibited.


