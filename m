Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B77B5606A333
	for <openbmc@archiver.kernel.org>; Tue, 22 Dec 2026 02:39:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=f4T3s8Ae
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jtfT76ddjz3bTf;
	Tue, 22 Dec 2026 13:38:51 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=192.198.163.5
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797893554;
	cv=none; b=ZMlMuivozzE4726lKy2qBXYT43ThSz6iDw/RKg9Z009Dp/1+ggNsVbjyvDC80ZccegAXA+Wc93o4SgHYzd9FzZBog2R2csFlUMv3QhnmTbw8koPDFOGnzDfYA3vmMqHS22Q/wj4Y+uBBpzh2B2VnahW/xox2paoAfeb/rpDnCiFMq0a56ynSrmTKh75ac3/X3W5HjnZMZVhmSYnXS28eW8NOl/cjOHF2IZiUXPAlU7++Bop9as49Yn3aKP9ymjGrL3PHp6FT/O3C4TAo10HUKneA/AKihUMVq0uHiexqZ6PvKCB78DxnvJwhUqhGAQ0RyBXd1OEgukDtKBJkNjjqAg==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797893554; c=relaxed/relaxed;
	bh=85gRbD2zZii7uMbm2vTOqa+Dt1DUhHRTUWIs44RVsX4=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type; b=Zh8SgmP796meBVTB87Moq+YDHz4aoZE15Z1VgiqbQob3xJJJMOuQVxbkYF/pHX0BQF84fdKVDkNqK3EnSgfAa40imF1cs3Bivcm4SZt0glRq6kj/6GG+Fdz2wlbBoQ5ouXZm8hme4kXAqoSpalHxdVIKK7nntKIOaTojYW3hD/q6WrDknaDEd4fQMlcaqYDamPOb8tKgOerf1LRTxcrjRievKUJcqs/CcD0PdHB7rLUiVojUlePlQtwfdg5nBNk3KbYamyinSdUkyp1O/ByFkstav1objTR+cqEKG+V2aKmFhL8LWkCnLQ1nhixmMtslQSHousOJhTT6DgGkTyh4/g==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=intel.com; dkim=pass (2048-bit key; unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=f4T3s8Ae; dkim-atps=neutral; spf=pass (client-ip=192.198.163.5; helo=mgamail.intel.com; envelope-from=dawid.glazik@intel.com; receiver=lists.ozlabs.org) smtp.mailfrom=intel.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=f4T3s8Ae;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=intel.com (client-ip=192.198.163.5; helo=mgamail.intel.com; envelope-from=dawid.glazik@intel.com; receiver=lists.ozlabs.org)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.5])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jtYS0747Cz30WX
	for <openbmc@lists.ozlabs.org>; Tue, 22 Dec 2026 09:52:32 +1100 (AEDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797893553; x=1829429553;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=JlfWIBniLYq4uTe886tZLXsLncc0Sku6SQYZF+Cs9F0=;
  b=f4T3s8AeyP7wLE6lGn4y4R1afFxpdSABqAkzeSPBsouY63qYaH7s3oYk
   CaTAmGHsQL/kH+Li6bY9acWGBsZqFIaoH5m/oE6WJwkMyjMWakxTZE5T6
   VVxIlYxJg9bS6exVL2AoJ11CuykEiP2/9e/X/zYWzn6zwjAb6XIrZci4S
   yCQiEQQTLbAYIM1ffBvY11vTVud/tZhGNYV5JF8sfgeAO7VfZmQaSxU88
   9cg33byJHIdikiLPgIUNTzzc5RdkXIemmUyPq0F4lb3pSrtYqrZG9WcuY
   NoHtEntxw2cDqUxSJKITBrQ5YzGJVn+fpMGh87hw8+D2i6zRVxHfPElc+
   A==;
X-CSE-ConnectionGUID: SgbOZ+SATa6/PpMBLMTBeA==
X-CSE-MsgGUID: i7W1C17HTJC6bqWEhWrf7A==
X-IronPort-AV: E=McAfee;i="6800,10657,12003"; a="986210"
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="986210"
Received: from fmviesa009.fm.intel.com ([10.60.135.149])
  by fmvoesa115.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 21 Dec 2026 14:51:26 -0800
X-CSE-ConnectionGUID: uQ1o9GTsSXaCJ6Das0I+Ww==
X-CSE-MsgGUID: VfQysQfqRpSGnb3vgCXcIg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="19147201"
Received: from gklab-103a-129.igk.intel.com ([10.91.103.129])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 21 Dec 2026 14:51:25 -0800
From: Dawid Glazik <dawid.glazik@intel.com>
To: openbmc@lists.ozlabs.org
Cc: joel@jms.id.au,
	andrew@codeconstruct.com.au,
	Dawid Glazik <dawid.glazik@linux.intel.com>,
	Conor Dooley <conor.dooley@microchip.com>,
	Guenter Roeck <linux@roeck-us.net>
Subject: [PATCH linux dev-6.18 1/2] dt-bindings: trivial-devices: Add MPS MP9946
Date: Tue, 22 Dec 2026 00:41:20 +0100
Message-ID: <20261221234121.3260697-2-dawid.glazik@intel.com>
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

---------------------------------------------------------------------
Intel Technology Poland sp. z o.o.
ul. Slowackiego 173 | 80-298 Gdansk | Sad Rejonowy Gdansk Polnoc | VII Wydzial Gospodarczy Krajowego Rejestru Sadowego - KRS 101882 | NIP 957-07-52-316 | Kapital zakladowy 200.000 PLN.
Spolka oswiadcza, ze posiada status duzego przedsiebiorcy w rozumieniu ustawy z dnia 8 marca 2013 r. o przeciwdzialaniu nadmiernym opoznieniom w transakcjach handlowych.

Ta wiadomosc wraz z zalacznikami jest przeznaczona dla okreslonego adresata i moze zawierac informacje poufne. W razie przypadkowego otrzymania tej wiadomosci, prosimy o powiadomienie nadawcy oraz trwale jej usuniecie; jakiekolwiek przegladanie lub rozpowszechnianie jest zabronione.
This e-mail and any attachments may contain confidential material for the sole use of the intended recipient(s). If you are not the intended recipient, please contact the sender and delete all copies; any review or distribution by others is strictly prohibited.


