Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70391606A31A
	for <openbmc@archiver.kernel.org>; Sat, 26 Dec 2026 04:22:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Udf6PSh3
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jx8ZD2gxGz3bbm;
	Sat, 26 Dec 2026 15:21:56 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=198.175.65.12
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797928462;
	cv=none; b=mdVrdBspBf5D4sNuRrH+WjZy5Nlos8d9b72HI1Ob1I220lBWrPGZtwk26R7g1xLvD90Xv5zzpwglUyFCgn9CyJmtIfduoSN0e/F1AT9xsjd7uwjk4KMhX+artg78r2dHrquERKnzqIbv/8tPkiN+YrZ9NCxlkiO4yJ00TarpDi+UYEPf8sFpQMs7Xh+76pD3REtz7vev0nLzmBYc0eUYDuN6nhK/C0VxK2oS9lFI+4zO4U3Y9Enp220H9hyH3ZjpjabbiVh+7VaYSZ5OJTJXtX9OjhQI7K3SWPYvAGI8rvNzn2K4bmB18zEfan4mrvNfrgdfB9XHq6Z7dNsevsS2+A==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797928462; c=relaxed/relaxed;
	bh=ib0Jy+gkicMFcii7LQeTWltpkzv2XRgJ5UzEZ4IZuhw=;
	h=From:To:Cc:Subject:Date:Message-ID:MIME-Version; b=hbgvIKrnGFhq+p33eHS9TnbHxsuKMCsr4gXyzvFbyWcRqx1G4bVLhAmMOj2HKo635v1/x7WWswUxARELohRjN46uf2dU1jYG8o4gT6vOZGjT/R1GhkmiYpgTeBzCK511fkyygQK/Y90pyNagqp4rW4Ju6v3O+H69pWLNxQB8guUzsEGbqVXOfhgNAm+6AYsMceCdYu3SarOc3XZt+zGz4ISDJOYEDUngAVMx7DdBVFyUlxCZWViSt0EiTUKmIWtvZ9FN3305gjVGrbqi9CAIjwk9In8YULkE/C517Emy4NgXPM0bzqA5kRdLCjc9MGJlA9crB7ARXl7fMZDUnIVkpA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com; dkim=pass (2048-bit key; unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Udf6PSh3; dkim-atps=neutral; spf=pass (client-ip=198.175.65.12; helo=mgamail.intel.com; envelope-from=dawid.glazik@linux.intel.com; receiver=lists.ozlabs.org) smtp.mailfrom=linux.intel.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Udf6PSh3;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=linux.intel.com (client-ip=198.175.65.12; helo=mgamail.intel.com; envelope-from=dawid.glazik@linux.intel.com; receiver=lists.ozlabs.org)
X-Greylist: delayed 64 seconds by postgrey-1.37 at boromir; Tue, 22 Dec 2026 19:34:18 AEDT
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.12])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jtpMG6kPnz2ySm
	for <openbmc@lists.ozlabs.org>; Tue, 22 Dec 2026 19:34:18 +1100 (AEDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797928459; x=1829464459;
  h=from:to:cc:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=ib0Jy+gkicMFcii7LQeTWltpkzv2XRgJ5UzEZ4IZuhw=;
  b=Udf6PSh3wNz+Nz5ZAfgw9zvCVl+Yo8MG5J72xSrJEbqYqaZHui5wlWdk
   XdNq8nTMAWHQh4jFv0wJjmiys6H+01f19pEDoC7IQ5FlMXFce9sbALWYH
   ki/jeTO4ugKhOtPROmkpgpLrrv8f2B9hBSGnd5pQJUfhnZMbSE233nHAU
   kFG1YIMX6FH5Gr2nZmynmMXs9/IXxmZTzYn4+FgYW7+AslCb3HuuUsgLv
   xXr078zDmUfcl59s1+b1iSM1wkIONWw967/L8gyqX2ZfmsogbbwB+BPR5
   sY3DeQ07WFnZYZGFPdN7J3Rr4NPvuGHW/iVXKycoREqEmBVPyLxhSwWkA
   w==;
X-CSE-ConnectionGUID: bZNXTKSFTXisdyG+RecnuQ==
X-CSE-MsgGUID: 0AaAZQRJT12ZYDAVZMrdpA==
X-IronPort-AV: E=McAfee;i="6800,10657,12003"; a="6947002"
X-IronPort-AV: E=Sophos;i="6.29,119,1794902400"; 
   d="scan'208";a="6947002"
Received: from fmviesa013.fm.intel.com ([10.60.135.153])
  by orvoesa104.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 22 Dec 2026 00:32:57 -0800
X-CSE-ConnectionGUID: dvTJNBuGSwCTNfy2NL7quw==
X-CSE-MsgGUID: 7LRdahtzTNqb354IjvO+kQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,119,1794902400"; 
   d="scan'208";a="20935771"
Received: from gklab-103a-129.igk.intel.com ([10.91.103.129])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 22 Dec 2026 00:32:56 -0800
From: Dawid Glazik <dawid.glazik@linux.intel.com>
To: openbmc@lists.ozlabs.org
Cc: joel@jms.id.au,
	andrew@codeconstruct.com.au,
	Dawid Glazik <dawid.glazik@linux.intel.com>
Subject: [PATCH RESEND linux dev-6.18 0/2] hwmon: (pmbus/mp9945) Add support for MP9946
Date: Tue, 22 Dec 2026 10:23:20 +0100
Message-ID: <20261222092322.3264338-1-dawid.glazik@linux.intel.com>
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
X-Spam-Status: No, score=-12.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Backport of MP9946 support from hwmon-next to dev-6.18:

  1f87e61a60e9 ("dt-bindings: trivial-devices: Add MPS MP9946")
  e211070194ab ("hwmon: (pmbus/mp9945) Add support for MP9946")

Both had minor context conflicts: trivial-devices.yaml differs in
neighbouring entries, and mp9945.c uses the older i2c_device_id
initializer style on dev-6.18.

Resent from the correct address; please disregard the previous
posting from dawid.glazik@intel.com:
https://lore.kernel.org/openbmc/20261221234121.3260697-1-dawid.glazik@intel.com/

Link: https://lore.kernel.org/all/20261208154214.4116969-1-dawid.glazik@linux.intel.com/

Dawid Glazik (2):
  dt-bindings: trivial-devices: Add MPS MP9946
  hwmon: (pmbus/mp9945) Add support for MP9946

 Documentation/devicetree/bindings/trivial-devices.yaml | 2 ++
 Documentation/hwmon/mp9945.rst                         | 6 +++++-
 drivers/hwmon/pmbus/Kconfig                            | 4 ++--
 drivers/hwmon/pmbus/mp9945.c                           | 7 +++++--
 4 files changed, 14 insertions(+), 5 deletions(-)

-- 
2.43.0


