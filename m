Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B18B606A31D
	for <openbmc@archiver.kernel.org>; Tue, 15 Dec 2026 21:31:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=KV0iqWjt
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jpqwn1CZXz30Vb;
	Wed, 16 Dec 2026 08:31:05 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::1345"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797369989;
	cv=none; b=eqRs2atMJybje4lEIxbJNJUOnYBRPegh0tp+OgPmXgKQ/Z9TqidHhIiHtVAGRVq/4rxtP/Aq1QtPx8YhK0iH5dVxdZUyA6z3uO+aIiyP08ujFNJSik06FKmzaDnt/ney0F9SXfmX5tZ3txuPoAlsmbLtuIgDlqbZBpG3IOlkvN8DRacYyuKAlLqYRcIrY0HdrsGSg7ASzooSQE58sgSZLcl0Iznq2WpqT55X/HdjelbtPG5ECzKfjcdiU0Onpf5c8yX4IOfj/5UhJkL0CAV6ihwMa5Tr1TBXuXIeC3u7AVB9v4FyGQZM9uOxC2Kyq3ab2+pk9N/6suhQ3WBY5nHz6g==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797369989; c=relaxed/relaxed;
	bh=3Mo5djaOkxa1bnW99B1xKFqbOXPW3O8oC31PSKSfnvc=;
	h=Date:In-Reply-To:Mime-Version:References:Message-ID:Subject:From:
	 To:Cc:Content-Type; b=AfKXBgAXGD0iDI31OaUoTuCAr+vE64paqg2bJ7DepMO61VZtBAqFKYCl1lsiICfbNGO7HKaI5JQSzuuju4kZ+acwJjos7xSX3TfrbwcDMqXRkhii5aSYF2aHybVgYLAYninQDBevx1Y4HSzeqEKm0JQOTXeaRDUNjd8CJO9MBy3E96FCRqWFPjSf9CXME3ONJPat+dFYoKbhEpHzlMsJcYyTEI0EVlb1ZCL+9wVhv8GPoLhGkjMmV1M2KY9GPRQFuDqDB9lbytuXlhh4JxdUq8zF4tiyUQixSI+9bWJKmO483wggelUKrdpzmZe4sfYUpM6dAuHDbxzVHl9B8T7jew==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=reject dis=none) header.from=google.com; dkim=pass (2048-bit key; unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=KV0iqWjt; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::1345; helo=mail-dy1-x1345.google.com; envelope-from=3grahawgkb8kt0qps6d1v33v0t.r3134t2q1r0x787.3e0pq7.36v@flex--elbadrym.bounces.google.com; receiver=lists.ozlabs.org) smtp.mailfrom=flex--elbadrym.bounces.google.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=KV0iqWjt;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=flex--elbadrym.bounces.google.com (client-ip=2607:f8b0:4864:20::1345; helo=mail-dy1-x1345.google.com; envelope-from=3grahawgkb8kt0qps6d1v33v0t.r3134t2q1r0x787.3e0pq7.36v@flex--elbadrym.bounces.google.com; receiver=lists.ozlabs.org)
Received: from mail-dy1-x1345.google.com (mail-dy1-x1345.google.com [IPv6:2607:f8b0:4864:20::1345])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jpqqS3fj0z30NF
	for <openbmc@lists.ozlabs.org>; Wed, 16 Dec 2026 08:26:28 +1100 (AEDT)
Received: by mail-dy1-x1345.google.com with SMTP id 5a478bee46e88-3869865a304so2807296eec.0
        for <openbmc@lists.ozlabs.org>; Tue, 15 Dec 2026 13:26:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797369986; x=1797974786; darn=lists.ozlabs.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3Mo5djaOkxa1bnW99B1xKFqbOXPW3O8oC31PSKSfnvc=;
        b=KV0iqWjtKpr1oilyjqq+aaKl0F3+xGJJCTQtnW1Tr6jXXzQpg9K9AnMe9qSKwcb9aJ
         olRNPxniInh5b02nGDp1epGUJ2G36kyB1wgI0ABppxSHsETEUWeLDWoh8z+mEboGk7E5
         KSImGyactK33cmFvqCjROAid2FeN+m+qhpPTqe/YnsAJeokh1AtggrpOaKimS3dFd0Rs
         3DLz4NDc4k7rR//01+EHOpDWre0c0suYuaMOt4p+nBpd4A7Zkn1PUMewbP3kO+GL8xfO
         BJ4BcF+sMmcG+SQWgmN+cHgQEAeELqqVHstu3IquUOnHGW+XXGmlW6UZwoUktK6bObDF
         gyIw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797369986; x=1797974786;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3Mo5djaOkxa1bnW99B1xKFqbOXPW3O8oC31PSKSfnvc=;
        b=gtHYUeVjoD1dvFHxva60D+GEvaJQyxOVH4/topdW8telqAE3aRlSX+M5kEH63YPhMT
         WMZsLLmryI1N5laJFCAYxrXLVvCnS8/4BFtTAKPj4zXAGM8smRX52sQQaGgZ7GbRJyXc
         fjzHwTZeswt+pWq1FthCjNVwVIVmMAW15BV15bVfQPEDWuFUqWB4gK4OhPXso2Aw9lvi
         vjRwVOL/O2I0BE0YBrlStEppnixWZWu9o+VBcCjwRxsyuDc4Yxp5KUHtmcb66LZTQHcP
         bwSHm3bqiRUKIEY9qCtGFwujTFpDXRHGeSUNK+QjWu9dp09dS6+ZL6JeO8EWnSPbN4Eh
         5VyQ==
X-Forwarded-Encrypted: i=1; AL+hErHRLJhzgNL8fq+KS0ydoE2nOji6itL1ooZ5GIRDumAHBTNYbGYoIXaMCHTbOCj75xw7VXlwv7IE@lists.ozlabs.org
X-Gm-Message-State: AB4q+uEwxFgbw/DtfJp1jopcaHJ+i6gJOMlpq30e8EuX52dOVL4UZCYr
	hTCiyajyvIpiqUEl3jXd+SCPNDI/zzkdsl5zhRCSkDIUt+nftXBHbx3ZaPytqV3mMg4hlFjJV/8
	eUAMrGYhpNcZquA==
X-Received: from dybhj29.prod.google.com ([2002:a05:7301:281d:b0:386:b61f:b88e])
 (user=elbadrym job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:693c:2201:20b0:376:6530:248f with SMTP id 5a478bee46e88-38a546462d5mr566065eec.24.1797369986086;
 Tue, 15 Dec 2026 13:26:26 -0800 (PST)
Date: Tue, 15 Dec 2026 21:16:38 +0000
In-Reply-To: <1797369397.series_1_spi_aspeed.cover.elbadrym@google.com>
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
References: <1797369397.series_1_spi_aspeed.cover.elbadrym@google.com>
Message-ID: <1797369397.series_1_spi_aspeed.01.elbadrym@google.com>
Subject: [PATCH 1/2] spi: aspeed: Iterate HCLK dividers from fastest to
 slowest during calibration
From: Mo Elbadry <elbadrym@google.com>
To: Chin-Ting Kuo <chin-ting_kuo@aspeedtech.com>, =?UTF-8?Q?C=C3=A9dric_Le_Goater?= <clg@kaod.org>, 
	Mark Brown <broonie@kernel.org>
Cc: Joel Stanley <joel@jms.id.au>, Andrew Jeffery <andrew@codeconstruct.com.au>, 
	Ryan Chen <ryan_chen@aspeedtech.com>, Billy Tsai <billy_tsai@aspeedtech.com>, 
	linux-spi@vger.kernel.org, linux-aspeed@lists.ozlabs.org, 
	openbmc@lists.ozlabs.org, linux-arm-kernel@lists.infradead.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
X-Spam-Status: No, score=-23.5 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_IN_DEF_DKIM_WL autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

aspeed_spi_do_calibration() currently sweeps HCLK dividers from slowest
(HCLK/5) to fastest (HCLK/hdiv_max) and runs data->calibrate() on every
divider below max_freq without stopping once a valid timing point is
found. Because each divider overwrites best_freq on success, the
calibration work performed on slower dividers is discarded whenever a
faster divider succeeds.

In addition, on AST2400/AST2500 (aspeed_spi_calibrate()), a subsequent
failing faster divider leaves its last failed sweep value in the timing
register after a slower divider already succeeded. On AST2600/AST2700
platforms where aspeed_spi_ast2600_calibrate() performs a full 2D
HCLK/DI delay sweep, calibrating every slower divider performs 2x-4x as
many calibration sweeps (1-3 redundant divider sweeps) during controller
probe and delays kernel boot unnecessarily.

Iterate from data->hdiv_max up to 5 (highest to lowest frequency) and
stop as soon as the highest valid SPI clock passes calibration. If a
faster divider fails calibration, the loop continues cleanly to the next
slower divider, preserving fallback behavior.

Signed-off-by: Mo Elbadry <elbadrym@google.com>
---
Notes (not for commit message):
- Cross-compiled (W=1 KCFLAGS="-Werror") for ARM64 & ARM32 (PM=y/n) and
  boot-tested backports on emulated AST2600/AST2700 QEMU targets; not yet
  tested on physical 50-100 MHz AST2600/AST2700 silicon (Step 8).
- Analysis and initial drafting assisted by an AI coding tool; reviewed
  and verified by the submitter (Documentation/process/generated-content.rst).

 drivers/spi/spi-aspeed-smc.c | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/drivers/spi/spi-aspeed-smc.c b/drivers/spi/spi-aspeed-smc.c
index e9fd9f3b55..8c7bdf24e3 100644
--- a/drivers/spi/spi-aspeed-smc.c
+++ b/drivers/spi/spi-aspeed-smc.c
@@ -1408,8 +1408,8 @@ static int aspeed_spi_do_calibration(struct aspeed_spi_chip *chip)
 			     golden_buf, 0x100);
 #endif
 
-	/* Now we iterate the HCLK dividers until we find our breaking point */
-	for (i = 5; i > data->hdiv_max - 1; i--) {
+	/* Iterate from fastest to slowest HCLK divider and stop at first pass */
+	for (i = data->hdiv_max; i <= 5; i++) {
 		u32 tv, freq;
 
 		freq = ahb_freq / i;
@@ -1420,11 +1420,12 @@ static int aspeed_spi_do_calibration(struct aspeed_spi_chip *chip)
 		tv = chip->ctl_val[ASPEED_SPI_READ] | ASPEED_SPI_HCLK_DIV(i);
 		writel(tv, chip->ctl);
 		dev_dbg(aspi->dev, "Trying HCLK/%d [%08x] ...", i, tv);
+		exec_calib = true;
 		rc = data->calibrate(chip, i, golden_buf, test_buf);
-		if (rc == 0)
+		if (rc == 0) {
 			best_freq = freq;
-
-		exec_calib = true;
+			break;
+		}
 	}
 
 end_calib:
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog


