Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2AD7E606A31A
	for <openbmc@archiver.kernel.org>; Tue, 22 Dec 2026 02:39:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=E5a8doK9
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jtfTS2XsMz30YZ;
	Tue, 22 Dec 2026 13:39:08 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=192.198.163.5
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797893552;
	cv=none; b=WU7zQcR3S9IQOQGAVddzcBquxZcgTKMz+yryvMebBbOstUwdJuiqbTEfxj8mnYu8TiuE29N8r42M1p9wvZyXG0YH6jnE6lhwery3Zgb7WNSsBo8qkBhSz8BG9vmpFitm9q5bahj9Gg+9LPYWqAvaBUphtHo+kCthAtYaKCR+FPzbO6IBD0HgxZ2NQo2MkW7WgPqvPrtQjI6jjiCzzCr+6+NQCjBGAMLD3pL4GalNSfuU4n+Uv5HVsObkyDP3VlAhwlmTeJ9uWrlqI+HuXzj2gMJ12WXRAnv5UxBKMH/ygJR7soWk9Pw4mavOkqgBTQo9aMyhvdKILi07HI7T1nuGbQ==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797893552; c=relaxed/relaxed;
	bh=fUrsjeFoLVkCjqQ3QMhlRCBTuD3eRDDI30JerZtvBt0=;
	h=From:To:Cc:Subject:Date:Message-ID:MIME-Version:Content-Type; b=BaSosBzXDEGCUxJG0TF8jaiBVWvmzDsWj8A+jjF/3EuAWRXiAH0lBNQJXCPldh44POp+ievbz4tBBck0xfByUg1q+gnsWWOrMkC8YfjJlIqxE4DZJeYvlskvPzrHbPE79/aWp6Tj/3PChJwonkPhW4M4wjCF5d8IF7ED5CDTQUQBFOiPFD9IOry1bNn9hlGnzqO47/hJcSCYrP609bX0nQ9uqolBZOK+u6yORlgL6060kfcF7gr8TXPZG0NUeOzG952cSEctWx2q9EGGN7F5SMstiV4ROdZVT3IhztfSAs0xGZSTCiCyJG5DwBSNVbkxW4dIQCZRsVqT0Cu8PZDQzA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=intel.com; dkim=pass (2048-bit key; unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=E5a8doK9; dkim-atps=neutral; spf=pass (client-ip=192.198.163.5; helo=mgamail.intel.com; envelope-from=dawid.glazik@intel.com; receiver=lists.ozlabs.org) smtp.mailfrom=intel.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=E5a8doK9;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=intel.com (client-ip=192.198.163.5; helo=mgamail.intel.com; envelope-from=dawid.glazik@intel.com; receiver=lists.ozlabs.org)
X-Greylist: delayed 64 seconds by postgrey-1.37 at boromir; Tue, 22 Dec 2026 09:52:30 AEDT
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.5])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jtYRy3zjLz2yf5
	for <openbmc@lists.ozlabs.org>; Tue, 22 Dec 2026 09:52:30 +1100 (AEDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797893551; x=1829429551;
  h=from:to:cc:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=64/HKY2eVqdAhVi2jSHex80l6wWWi6Keu1xySuI4Zhg=;
  b=E5a8doK9a0ZccEFEwekdVlsDJWUIJ25ssfYFt+a/1ppWZWntfgV3wIL3
   ZE8NJeNO3sinN6qgPN1wmjOgF4mqJFgFZCYcREeHY/C8TButSbnoxx88/
   cGdoyEH+okGNJt0vjvqeLQ/OKcPKrfQXFlhF0LkrG1iN7G6lqCgA8Px7Y
   kG9Cxn+tKR+y5ssYVrqNYPzTQBqQw64HufC1u2wksminF2t2FxxpF64v/
   dp6VM4XduOFZbAsZqinrB0D88b3CORWIxhCbAWToPD9DaqzpkeeW1LcoB
   ZC2s1ucQXhaULEMhHSVoZdGUOQDxaJHajDBgSMxWBHAVDcc3+g9wS8fA1
   Q==;
X-CSE-ConnectionGUID: /S+55f5hTfiMBWohBgsh5A==
X-CSE-MsgGUID: cmv5FOhvRr+gHH060vnV9Q==
X-IronPort-AV: E=McAfee;i="6800,10657,12003"; a="986202"
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="986202"
Received: from fmviesa009.fm.intel.com ([10.60.135.149])
  by fmvoesa115.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 21 Dec 2026 14:51:23 -0800
X-CSE-ConnectionGUID: 9doJJSRnRAyacO8YNeJztw==
X-CSE-MsgGUID: Mn5BLqXwRxirFj4BU1NVfQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="19147200"
Received: from gklab-103a-129.igk.intel.com ([10.91.103.129])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 21 Dec 2026 14:51:22 -0800
From: Dawid Glazik <dawid.glazik@intel.com>
To: openbmc@lists.ozlabs.org
Cc: joel@jms.id.au,
	andrew@codeconstruct.com.au,
	Dawid Glazik <dawid.glazik@intel.com>
Subject: [PATCH linux dev-6.18 0/2] hwmon: (pmbus/mp9945) Add support for MP9946
Date: Tue, 22 Dec 2026 00:41:19 +0100
Message-ID: <20261221234121.3260697-1-dawid.glazik@intel.com>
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
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Spam-Status: No, score=-14.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Backport of MP9946 support from hwmon-next to dev-6.18:

  1f87e61a60e9 ("dt-bindings: trivial-devices: Add MPS MP9946")
  e211070194ab ("hwmon: (pmbus/mp9945) Add support for MP9946")

Both had minor context conflicts: trivial-devices.yaml differs in
neighbouring entries, and mp9945.c uses the older i2c_device_id
initializer style on dev-6.18.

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

---------------------------------------------------------------------
Intel Technology Poland sp. z o.o.
ul. Slowackiego 173 | 80-298 Gdansk | Sad Rejonowy Gdansk Polnoc | VII Wydzial Gospodarczy Krajowego Rejestru Sadowego - KRS 101882 | NIP 957-07-52-316 | Kapital zakladowy 200.000 PLN.
Spolka oswiadcza, ze posiada status duzego przedsiebiorcy w rozumieniu ustawy z dnia 8 marca 2013 r. o przeciwdzialaniu nadmiernym opoznieniom w transakcjach handlowych.

Ta wiadomosc wraz z zalacznikami jest przeznaczona dla okreslonego adresata i moze zawierac informacje poufne. W razie przypadkowego otrzymania tej wiadomosci, prosimy o powiadomienie nadawcy oraz trwale jej usuniecie; jakiekolwiek przegladanie lub rozpowszechnianie jest zabronione.
This e-mail and any attachments may contain confidential material for the sole use of the intended recipient(s). If you are not the intended recipient, please contact the sender and delete all copies; any review or distribution by others is strictly prohibited.


