Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6AF93606A31A
	for <openbmc@archiver.kernel.org>; Sat, 26 Dec 2026 04:21:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=njQCws++
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jx8Yx4QjVz30WF;
	Sat, 26 Dec 2026 15:21:41 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=198.175.65.12
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797928465;
	cv=none; b=Gc5wlyff1kR37VHb5ucjuBlehvedLzV7MHMMWrjQ6C375nF3Vl7rqUVr1Hbgc2RBgO0J4EMI4iWtKRw/H6kaVYCa856WXLoLTv1J6NxXGKkEK6mKKyeX5jyj5cAaZ3A8KbyqwCH+wzoNQ7VaGcKVlJ00lFnKc/21uIqqvrAMct2QyJdPYgs7CloALe1P7Cp2YM5kIZQGBr5Z5nko1l2IS3+av0IgkAkeGXxDd6VumfQ0aPVGzgHa2+0TEvY5klw6A3YeN3uYREg+UO3qtiLk6lCJFj2IcUfo291jJyXaIznsx6CR8sDxg4KZ78eR0xsEnXUZDTzhj02Lhm9wsjs/JA==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797928465; c=relaxed/relaxed;
	bh=R7jJ0Z4OI5QXf4OaPkJjEjyyZqtbNz8VWS6MQs8S5+E=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=T+hnmpNpoxn28SPQui1SxkMJ+hsUx8h4Bb4+5SqGPgl02AueUgrJZUufkgORrHC0YHunprUxoRKLiZUA4nh1W11mrcpn1bQSbKbKa2lSnf7mNipvouLKaTP9ODCUqkoPqPfAmIJRZob6tSav1yCXnYej9Cpjs6Kt5FPNur1ia2Ts4lb3o4CTqbn2SGX2aaNNV2KrEuQZlupMMIU7eJq+83o+5ve5SzCQ7sKrDDwJO4Abg8d1kqdMxLMqOh8BQh7/Cqz+C7jSNKCkhOS2hJmSCkE6VpkTaJONRu/u/u/trVi4i51EJrD3Eq/PawbGeQytV3FvnuOV05AibdBaRu6IlA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com; dkim=pass (2048-bit key; unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=njQCws++; dkim-atps=neutral; spf=pass (client-ip=198.175.65.12; helo=mgamail.intel.com; envelope-from=dawid.glazik@linux.intel.com; receiver=lists.ozlabs.org) smtp.mailfrom=linux.intel.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=njQCws++;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=linux.intel.com (client-ip=198.175.65.12; helo=mgamail.intel.com; envelope-from=dawid.glazik@linux.intel.com; receiver=lists.ozlabs.org)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.12])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jtpMN4PRcz2ySm
	for <openbmc@lists.ozlabs.org>; Tue, 22 Dec 2026 19:34:24 +1100 (AEDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797928465; x=1829464465;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=R7jJ0Z4OI5QXf4OaPkJjEjyyZqtbNz8VWS6MQs8S5+E=;
  b=njQCws++oqU3ZSL5ORiYnZsVEFUpfwmz0PQsp+ZMNHGVWI6JEZnUycTq
   c3mGN58O4HM/1rMRB8fm7sZfPy48d9cavhOZN55NDMG9E6C/m3yioOm/S
   yHFM9sItqcXrGlX7pHtP0jWY/hC7Sf9ay93VsneGbgi2Qrw9FMdznjktd
   XhuGcWZ9cMypfXvG8JHx2wtFvwCieDNzWEwYnG75+NYN47/22N/WNxOZl
   LCpza7oDsUN2fdCrNvH2TwJVTWxmlT59YVDXtKEn9845BtXOszWlGpPCN
   mQIyzuaWynjP7YVKefqO4ytFE4HrI2QrM7iJgFxPvI38YkA2eqLI+bUFv
   w==;
X-CSE-ConnectionGUID: 77oR420rStyZwW1QrI1jXA==
X-CSE-MsgGUID: l7/1QXaORlifn85zYRiNsg==
X-IronPort-AV: E=McAfee;i="6800,10657,12003"; a="6947021"
X-IronPort-AV: E=Sophos;i="6.29,119,1794902400"; 
   d="scan'208";a="6947021"
Received: from fmviesa013.fm.intel.com ([10.60.135.153])
  by orvoesa104.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 22 Dec 2026 00:33:01 -0800
X-CSE-ConnectionGUID: bXwQ95XKQri66gxP74J9lA==
X-CSE-MsgGUID: D8/7k5CVQca5mJICMGRrhQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,119,1794902400"; 
   d="scan'208";a="20935790"
Received: from gklab-103a-129.igk.intel.com ([10.91.103.129])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 22 Dec 2026 00:33:00 -0800
From: Dawid Glazik <dawid.glazik@linux.intel.com>
To: openbmc@lists.ozlabs.org
Cc: joel@jms.id.au,
	andrew@codeconstruct.com.au,
	Dawid Glazik <dawid.glazik@linux.intel.com>,
	Guenter Roeck <linux@roeck-us.net>
Subject: [PATCH RESEND linux dev-6.18 2/2] hwmon: (pmbus/mp9945) Add support for MP9946
Date: Tue, 22 Dec 2026 10:23:22 +0100
Message-ID: <20261222092322.3264338-3-dawid.glazik@linux.intel.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261222092322.3264338-1-dawid.glazik@linux.intel.com>
References: <20261222092322.3264338-1-dawid.glazik@linux.intel.com>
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
X-Spam-Status: No, score=-17.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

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


