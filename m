Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D655606A32E
	for <openbmc@archiver.kernel.org>; Thu, 17 Dec 2026 18:15:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=g/akp+Ho
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jqzTY5Zj6z2yjs;
	Fri, 18 Dec 2026 05:14:57 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::1246"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797531297;
	cv=none; b=FJ4gKQRTUzRSvQRCqXRn6fV6yKEasjmt+ZYTM+XLHcsDpj/FqlsEuvkLK7zoEDsnKzYdCE4em6O7ENTy5fmbnFG+8AFgmw3xsudAu4hX6/1+jV+mzJkpOL4Q/JVByXeTTuEt4Jq3mWHQzz3afE+ggYuNTseNZ7GyHGNxVpWuY5XWHJiVLuANu9aPIe/SloAw0oz9HxYP1gu0red+s4FVqQ9fO2M+cEz7PL4aQ+h4lxYfOmZq+gN1qxzqd8pgRgPiq71sJKBxeKB2k77XXdBT2Q+fiKV5a1lSoWGo1otUEYCwi8TvlCYQ8YyZ0agPDJ64LyKv3++mAJNNDP3HbV1aEg==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797531297; c=relaxed/relaxed;
	bh=pTQ7gztaTwoSNok6J9sU/WYVv/xG7xewx6Yizzy3LTA=;
	h=Date:Mime-Version:Message-ID:Subject:From:To:Cc:Content-Type; b=Y4EDuQVRGYj2mE2zCPN2tNKWVijfL04N5DOT837gooJNMpspMh1q26MqmnwKhjbPEuhdeaAHKtKkNJNup0H0QqW44OQLrQWi+2/2g+Ic0WdirBKRijOblEQ7+DyyBR5yeNrwPZg8pA9GTwpmazaMsaZzR62G+CpcGxnesJsRhNAH+Tu30QoQGSbtN5xMoXSdgmfj+ro7A4pmPVBzf16trxQUeiPZNRtc4K5Z/ZjHj93Ib/R3KnzMNbftTQoYjGYL5IkLngW0YY9uc8kOiXYJat3nRZIHA7/RRiEEwfoHta9whg1gt4KoSw1IW6k6kgfCmLqR9LZ2UXR0p0E8nYQ0xQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=reject dis=none) header.from=google.com; dkim=pass (2048-bit key; unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=g/akp+Ho; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::1246; helo=mail-dl1-x1246.google.com; envelope-from=3ncykawgkb9k9g658mthbjjbg9.7jhjk9i6h7gdnon.jug56n.jmb@flex--elbadrym.bounces.google.com; receiver=lists.ozlabs.org) smtp.mailfrom=flex--elbadrym.bounces.google.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=g/akp+Ho;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=flex--elbadrym.bounces.google.com (client-ip=2607:f8b0:4864:20::1246; helo=mail-dl1-x1246.google.com; envelope-from=3ncykawgkb9k9g658mthbjjbg9.7jhjk9i6h7gdnon.jug56n.jmb@flex--elbadrym.bounces.google.com; receiver=lists.ozlabs.org)
Received: from mail-dl1-x1246.google.com (mail-dl1-x1246.google.com [IPv6:2607:f8b0:4864:20::1246])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jqzTX1hbvz2ygm
	for <openbmc@lists.ozlabs.org>; Fri, 18 Dec 2026 05:14:55 +1100 (AEDT)
Received: by mail-dl1-x1246.google.com with SMTP id a92af1059eb24-1b6202bd000so1712312c88.0
        for <openbmc@lists.ozlabs.org>; Thu, 17 Dec 2026 10:14:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797531293; x=1798136093; darn=lists.ozlabs.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=pTQ7gztaTwoSNok6J9sU/WYVv/xG7xewx6Yizzy3LTA=;
        b=g/akp+HoEzBNvKRdmKjrMT8axBVivX9+jPSP7NEo42ZXd4xiXoWDU84Yh2ULoMI9Kf
         dyHr0UkSok1jeNW/umCI6KcRjQKqCxKBnXDFYvvN9+W35EdbpDIIF3eiauKOC4xf2hCh
         y0gdwIwrYRkQOlahsV+txfMcZakpGJKHkvmhfbzU/tG+wNo/e+zguvaXo5Pjl3epm8M/
         X8QAEuCDYAVRzOU5Syle/teehh7i1xiJNB6o/O5GOZmxwKisgDOwK8VIa7d+26l+mb43
         o9FbKLIPb2IF5UGjJ3CtHIfgwX+8MEJ4/oKBFtnEfPUoG1J7YPnFLCOs1WZ7V1ObE9f8
         yEQA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797531293; x=1798136093;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pTQ7gztaTwoSNok6J9sU/WYVv/xG7xewx6Yizzy3LTA=;
        b=LIWlNBn9OavNJ/xM+1/85ZklyGnDwjgYnQXpbeQlBsN9umd5gXDiTUNEzucv8H2gs4
         P70vJQYRMDAcSRdBJyuzLX8HTNZcpB2aR3/AfYG+1idBfC3CIHu0bhKISnbRxdxq5MhM
         VKE1RMwaL2qCcOdkasdFLbZMSNtlAT/Flr3/xjSh1no4VTnHYcBU3W276oIrhAN97rfL
         4qBokpR7P+SP6ejd+0vE9D8FNT1duYrrjvm9DHzSvCPLiS+RgNnb5iMvTtWDMFPnfYGO
         wneoj3XNvF7IzdCmfoq/xlDfOhrCZ/ldfr/+r9UHyCcT//9DxacFI2iNlDhWfnHNQyjy
         q6Ow==
X-Forwarded-Encrypted: i=1; AL+hErEv1HcaEcgQpe90/WiIDiP9snE62D02G0adF+Bn8OpWyvI14pIR1DVCAf+98CnaneIKrRzHB7Jh@lists.ozlabs.org
X-Gm-Message-State: AB4q+uGU2fJjjrZh+lmlz7VBVuwUs+/6oaZ656sAyXTJ+WwdtvI4EIlJ
	TmOPn1WYaX6wnu+PrE+SL9/Oe+iFUM5HSaxJ7fmaix77ou5H2PCa+YS5uVAa/RGCHUi8tM0hjMM
	4CsEOcoMKr3DmHQ==
X-Received: from dlea1-n2.prod.google.com ([2002:a05:701b:4201:20b0:1b9:56c:17f9])
 (user=elbadrym job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:701a:cb8c:20b0:1b7:78c9:68b6 with SMTP id a92af1059eb24-1bc0acc866amr2410931c88.12.1797531292874;
 Thu, 17 Dec 2026 10:14:52 -0800 (PST)
Date: Thu, 17 Dec 2026 18:14:51 GMT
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
Mime-Version: 1.0
Message-ID: <1797531291.series_1_spi_aspeed.v2.00.elbadrym@google.com>
Subject: [PATCH v2 0/2] spi: aspeed: Speed up SPI calibration and avoid wiping
 slower timing
From: Mo Elbadry <elbadrym@google.com>
To: Chin-Ting Kuo <chin-ting_kuo@aspeedtech.com>, 
	"=?UTF-8?Q?C=C3=A9dric_Le_Goater?=" <clg@kaod.org>, Mark Brown <broonie@kernel.org>, 
	Cooper Huang <cooper_huang@aspeedtech.com>
Cc: Joel Stanley <joel@jms.id.au>, Andrew Jeffery <andrew@codeconstruct.com.au>, 
	Ryan Chen <ryan_chen@aspeedtech.com>, Billy Tsai <billy_tsai@aspeedtech.com>, 
	linux-spi@vger.kernel.org, linux-aspeed@lists.ozlabs.org, 
	openbmc@lists.ozlabs.org, linux-arm-kernel@lists.infradead.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
X-Spam-Status: No, score=-18.5 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_IN_DEF_DKIM_WL autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series updates spi-aspeed-smc calibration to:
1. Iterate HCLK dividers from fastest to slowest and stop on the first
   passing divider, avoiding redundant sweeps and fixing a bug where a
   failing faster divider clears the timing field already calibrated for
   a slower divider.
2. Use a single 16 KiB read pass per grid point during the
   AST2600/AST2700 2D timing sweep instead of 10 consecutive reads.

Changes in v2:
- Patch 1: Updated commit message per Cooper Huang's review to accurately
  describe clearing of the slower divider's timing field across
  AST2400-AST2700, added Fixes: eeaec1ea05c0, and added Reviewed-by /
  Tested-by tags.
- Patch 2: Added Cooper Huang's AST2600/AST2700 EVB calibration timing
  and grid comparison results, dropped the verify-and-retry loop per his
  suggestion to keep the change minimal, and added Reviewed-by /
  Tested-by tags.

Disclosure: An AI coding assistant (Gemini) assisted with drafting and
compile verification; all code and commit messages were reviewed by the
author.

Mo Elbadry (2):
  spi: aspeed: Iterate HCLK dividers from fastest to slowest during
    calibration
  spi: aspeed: Avoid 10x repeated reads per grid point during AST2600 2D
    sweep

 drivers/spi/spi-aspeed-smc.c | 30 +++++++++++++++++++-----------
 1 file changed, 19 insertions(+), 11 deletions(-)


base-commit: db76e4b3b62c3466ba829ce49da26324be6ae1f2
-- 
2.98.0.rc2.307.g244b56dba8-goog

