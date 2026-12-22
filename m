Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6595E606A31A
	for <openbmc@archiver.kernel.org>; Sat, 26 Dec 2026 04:22:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=XcmtOnlJ
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jx8Z90M5zz3bV5;
	Sat, 26 Dec 2026 15:21:53 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=198.175.65.12
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797928464;
	cv=none; b=Fj0rr/n0ps/KlSB1J98Kwl7VuO7PXEKvNZRv+CX3g6PuFHOjN1Oz1kdDvEJmWgG/4nEON2SldgcnsYFTk27ex9Aw+zx2JWS//OsxIGDDgvGY5VYK/2wuVloSiT4BFy5+IMzyLr2tvA+f6jCedSA2P+6p0YCIr1+9DYn102Ys/P3qOBG0g2J2Y3zFSbvyABR6PEuC3bmwy7rOWPJHcD8HtnT75P7TBotBvhdbjchFwI00JUbhUdRg7waW+j72zoTqU3d25LZuqZT09QU71nsRq+2nkUqjRtMKPCYPbkNPyGGIkz7AGfVbLTC9+DTHAQlQA8HPE0G2+cWFHFl6LYAA6Q==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797928464; c=relaxed/relaxed;
	bh=o1gz0VEoy7pEdimQdkkuqpaoGMtD+j26vrg2SEkVOJk=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=lzBpQzkciVBSYFaNl0LGuIJMAeDXaOI51lsdLos7PprwrAjhNAdv9OachQdbG0UQU5D4uXTmd90hKKiQJa7xRUZcWECjS7SVN3djSgtW3Fa2cNCE+u4DwHmCtuoxsWnOljQQ6sUbqXCohtxWz68eEsj9VvuNTNDUS1IwsJTDkE3IQO+pSP9C7mrXcg9aVNP24CqQQNemPWgzFKcWnI8OKqW8e0yh4y+N2UhSSUxlDsMpiTxEVlhL/JJDRRr1dSLmdQBTh0cZk+YPArhcDkRVA7rFrKAeicv9HmeNrcBtOxGARlZhxuwvWm8nGvSLDm+bFwnQjXNlm/GetvufHqdFcQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com; dkim=pass (2048-bit key; unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=XcmtOnlJ; dkim-atps=neutral; spf=pass (client-ip=198.175.65.12; helo=mgamail.intel.com; envelope-from=dawid.glazik@linux.intel.com; receiver=lists.ozlabs.org) smtp.mailfrom=linux.intel.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=XcmtOnlJ;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=linux.intel.com (client-ip=198.175.65.12; helo=mgamail.intel.com; envelope-from=dawid.glazik@linux.intel.com; receiver=lists.ozlabs.org)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.12])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jtpMM1yNpz2ySm
	for <openbmc@lists.ozlabs.org>; Tue, 22 Dec 2026 19:34:22 +1100 (AEDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797928464; x=1829464464;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=o1gz0VEoy7pEdimQdkkuqpaoGMtD+j26vrg2SEkVOJk=;
  b=XcmtOnlJIHXfOAqwc/NqdEDcXlouxFzPNkEBSJyUvesJs7CF12b3SnX3
   4ovVTt0K5GKXIeUq95jWvZCmjB9m0lkV4Zp3a6REPEAm/hmDXuNHMRfCd
   sXA/aZU/aYzYKeIupOR/eZOvEI6IbqVEE0Ra0laiwtRl9dvU1do2tEOBO
   1kNQyb4WeeqzXr+loH50YaFpbqJvYuScASzCTW96Xrx9ipdA29VbTW3dy
   zDk592jNKPaqbW0VdwVhVGvOkz9tXQ+5Dxi+yj1YuBK290Rw+bv6PMKyd
   9OhajC4PYYwFrrKCIm81cG80JWsHbwLaLlZlEH8HYCrzrAuAII8qtcTVV
   g==;
X-CSE-ConnectionGUID: 2gkhXQNeQj6ttQ//LVuY5A==
X-CSE-MsgGUID: BFkaxBEgRReHv4MbxdCiJg==
X-IronPort-AV: E=McAfee;i="6800,10657,12003"; a="6947010"
X-IronPort-AV: E=Sophos;i="6.29,119,1794902400"; 
   d="scan'208";a="6947010"
Received: from fmviesa013.fm.intel.com ([10.60.135.153])
  by orvoesa104.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 22 Dec 2026 00:32:59 -0800
X-CSE-ConnectionGUID: alVsmaVXT92Dr5OIP2R9LA==
X-CSE-MsgGUID: w09by/jkS7aIUaUx7y5zPA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,119,1794902400"; 
   d="scan'208";a="20935782"
Received: from gklab-103a-129.igk.intel.com ([10.91.103.129])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 22 Dec 2026 00:32:58 -0800
From: Dawid Glazik <dawid.glazik@linux.intel.com>
To: openbmc@lists.ozlabs.org
Cc: joel@jms.id.au,
	andrew@codeconstruct.com.au,
	Dawid Glazik <dawid.glazik@linux.intel.com>,
	Conor Dooley <conor.dooley@microchip.com>,
	Guenter Roeck <linux@roeck-us.net>
Subject: [PATCH RESEND linux dev-6.18 1/2] dt-bindings: trivial-devices: Add MPS MP9946
Date: Tue, 22 Dec 2026 10:23:21 +0100
Message-ID: <20261222092322.3264338-2-dawid.glazik@linux.intel.com>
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

Add the Monolithic Power Systems MP9946 single-phase digital step-down
converter. It is a lower current variant of the MP9945 with the same
PMBus interface.

Signed-off-by: Dawid Glazik <dawid.glazik@linux.intel.com>
Acked-by: Conor Dooley <conor.dooley@microchip.com>
Link: https://patch.msgid.link/20261208154214.4116969-2-dawid.glazik@linux.intel.com
Signed-off-by: Guenter Roeck <linux@roeck-us.net>
(cherry picked from commit 1f87e61a60e93d1f25026b867b983c027ed86e5f)
---
 Documentation/devicetree/bindings/trivial-devices.yaml | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/Documentation/devicetree/bindings/trivial-devices.yaml b/Documentation/devicetree/bindings/trivial-devices.yaml
index 677c0088ddad..f8517bcc6bb3 100644
--- a/Documentation/devicetree/bindings/trivial-devices.yaml
+++ b/Documentation/devicetree/bindings/trivial-devices.yaml
@@ -337,6 +337,8 @@ properties:
           - mps,mp9941
             # Monolithic Power Systems Inc. digital step-down converter mp9945
           - mps,mp9945
+            # Monolithic Power Systems Inc. digital step-down converter mp9946
+          - mps,mp9946
             # Monolithic Power Systems Inc. multi-phase controller mp29502
           - mps,mp29502
             # Monolithic Power Systems Inc. multi-phase controller mp29608
-- 
2.43.0


