Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F1CA606A32D
	for <openbmc@archiver.kernel.org>; Wed,  9 Dec 2026 11:02:17 +0000 (UTC)
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jktFs503Yz2yk6;
	Wed, 09 Dec 2026 22:02:09 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=211.20.114.72
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796814129;
	cv=none; b=AzVNXnTsy/4IO/7davvHQ1JVUA1x9QZ8a1BPhvc5tus76dW++wDfwRgHW98wdNRcP5NuKv2rX5agRspzNfMOVFLiyjWz1FQzuVx0ZUmA+NO0Shb3jamVjgYhLA7iTXoxFv602UMgn3EqaIEU1G2nEu62AMlmRBxO4cnnG8U6TNH9Su0imXwDEOVuop9Up/R2XIzOWP7sQ2D6Ga6G9zCujOAtgeYLi80VCWY++MCaIXV0RYouRtupW+yAu3/anIL48RK74Ac3s3x9xq647oPHgGVTYgmVrQP+JeioTJI8tU75+OAL2Zxq6S12u6hrOGMXb4takahTJlTgjawOyj3vCA==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796814129; c=relaxed/relaxed;
	bh=dYaGGbz6oFXbJBrEt90pwss70MkXEhdWxyf7/JiQnOk=;
	h=From:Subject:Date:Message-ID:MIME-Version:Content-Type:To; b=NBQaI6fNNRkXn7ucYqa+9kyJmR6CB4cjIgUIZUIKgrWXnmIbXuD3Wi6WSi5wsN4y5d6Pz97agHT/lgi+h9tegSYlgELzIN/dANg2A+F6lewgqLgx5UxjKBDAo50UZ7MmoROZPwQBWXv2NoMBlItXrbDTXDdHL0nk+kcx77ZewBiMqnia/VfKPo9oVYJzxg70CFoXohmgkweFjB+ySyLCRBIUKLE6O+M0+vL7kQXsbrPx4voeJvr7BJdQjAlu91lvWk8r8KUFaJIUFs2/0PeG7N439jqW5W9pLyI8QwyJg3XHl71+LMn2Wfl0dXW6fAUBfYpciZuEjVNBrgrys3EBKw==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=aspeedtech.com; spf=pass (client-ip=211.20.114.72; helo=twmbx01.aspeedtech.com; envelope-from=billy_tsai@aspeedtech.com; receiver=lists.ozlabs.org) smtp.mailfrom=aspeedtech.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=aspeedtech.com
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=aspeedtech.com (client-ip=211.20.114.72; helo=twmbx01.aspeedtech.com; envelope-from=billy_tsai@aspeedtech.com; receiver=lists.ozlabs.org)
Received: from twmbx01.aspeedtech.com (mail.aspeedtech.com [211.20.114.72])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jktFr3kjgz2xqv
	for <openbmc@lists.ozlabs.org>; Wed, 09 Dec 2026 22:02:08 +1100 (AEDT)
Received: from TWMBX01.aspeed.com (192.168.0.62) by TWMBX01.aspeed.com
 (192.168.0.62) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.1748.39; Wed, 9 Dec
 2026 19:01:52 +0800
Received: from [127.0.1.1] (192.168.10.13) by TWMBX01.aspeed.com
 (192.168.0.62) with Microsoft SMTP Server id 15.2.1748.39 via Frontend
 Transport; Wed, 9 Dec 2026 19:01:52 +0800
From: Billy Tsai <billy_tsai@aspeedtech.com>
Subject: [PATCH linux dev-6.18 0/3] iio: adc: aspeed: Backport AST2700 ADC
 support
Date: Wed, 9 Dec 2026 19:01:09 +0800
Message-ID: <20261209-b4-adc-ast2700-dev-6-18-v1-0-cd52c6a2b76c@aspeedtech.com>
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
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAPU0GWsC/x2MQQqDMBAAvxL23JXstrXRr4iHaFa7UNKSqAji3
 xs8DszMAVmSSobWHJBk06zfWIBuBsa3j7OghsLAlmti2+DwQB9G9Hnhl7UYZMMaySE1LsjTTYO
 /M5T6l2TS/Tp38NG47uZyK3LQn+cfMHz+T3kAAAA=
X-Change-ID: 20261209-b4-adc-ast2700-dev-6-18-198de58fba32
To: <openbmc@lists.ozlabs.org>, <andrew@codeconstruct.com.au>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796814112; l=1451;
 i=billy_tsai@aspeedtech.com; s=20251118; h=from:subject:message-id;
 bh=CrFAtRVjE8PMjZ3OQMTOAFLVQHkb4rilLfVdZfo0LEA=;
 b=I7mqCDJ05cp88wGJmqVhOwKtSbMRHrOejHWjy/F1k9rr2iASnZq3zJeLW0QvJGWqOiv5Cz5eA
 c8ZG1Na/FQDCzU7Jhi16gVvKLP0+FCP+651lLcrdWoXXPWwHT/a3AF/
X-Developer-Key: i=billy_tsai@aspeedtech.com; a=ed25519;
 pk=/A8qvgZ6CPfnwKgT6/+k+nvXOkN477MshEGJvVdzeeQ=
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series backports the AST2700 ADC support and the trimming-data
SCU lookup fix to dev-6.18.

dev-6.18 already describes the AST2700 ADC nodes in
aspeed-g7-soc1.dtsi, including the aspeed,trim-syscon phandle, and
carries the binding change that adds aspeed,trim-syscon from the stable
tree. However, the driver only matches the AST2400/2500/2600
compatibles, so the AST2700 ADCs do not probe.

Patches 1-2 add the AST2700 compatibles to the binding and the driver.
Patch 3 makes the driver read the reference-voltage trimming data from
the SCU given by aspeed,trim-syscon, which on AST2700 is SCU1. It carries
Cc: stable, but its Fixes: target first appeared in v6.19, so it will not
reach dev-6.18 through the 6.18.y stable updates.

All three patches apply cleanly on top of dev-6.18.

Signed-off-by: Billy Tsai <billy_tsai@aspeedtech.com>
---
Billy Tsai (3):
      dt-bindings: iio: adc: Add AST2700 ADC compatible strings
      iio: adc: aspeed: Add AST2700 ADC support
      iio: adc: aspeed: Use syscon phandle for trimming data when available

 .../bindings/iio/adc/aspeed,ast2600-adc.yaml       |  2 +
 drivers/iio/adc/aspeed_adc.c                       | 59 +++++++++++++++++++---
 2 files changed, 54 insertions(+), 7 deletions(-)
---
base-commit: 3726eaf3f7e7287041ba228fc23d560acfe807b8
change-id: 20261209-b4-adc-ast2700-dev-6-18-198de58fba32

Best regards,
-- 
Billy Tsai <billy_tsai@aspeedtech.com>


