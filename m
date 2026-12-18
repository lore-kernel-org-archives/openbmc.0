Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9664606A32D
	for <openbmc@archiver.kernel.org>; Fri, 18 Dec 2026 09:54:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=ZYwu8rY2
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jrNKG4TCHz3bcf;
	Fri, 18 Dec 2026 20:54:10 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::631"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797587650;
	cv=none; b=WzA41iHdUn4DCJj/Uz6vJpsAJOH8S1jHoWbQH+ZMb8OufsbBFNGl64X+Btg73a4bbCNCJ4aEsA5mTlP7n1JErpLC15bfJoM6opi/4F4VOlmv8ZBb5OEvPqNpRPpBBY4wCj7l2r0EUkI3Q+EzPm36AOMkzJntR1ZPf1c7JBacJCjS21pfRDoX2SIlBH7JzHcdceJeZlaYoDb7WEk+FSSCqitufDPcrPM+X+NU6dlbF7XjUHOFBXCwGiyXDFG1ysdnOlwo/nlC4zPrSMyBl9kLY+vW7U2C2XcAYlRKigdn1jfXWJM9ivM1p1djEtsFNjRyvq61AJn5ckFSNzTiWbLvGw==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797587650; c=relaxed/relaxed;
	bh=+I2Ju61BGp4IrMZh1GLHqtwG7KDfSHE4ldKvmeXqGsY=;
	h=From:To:Cc:Subject:Date:Message-ID:MIME-Version; b=lUb47duBcmbHbrmyOXoBDBl+TAfeGMgeZKJ6PqumjDqkzcfnM3o6TMGCIior7Yztxun1sNZL/3qxv/DfsRE3on8OLqqbxd//1yYqIgw3Zaal61SqRzrZBKpWlU8KUjVUGL+DfQYAdBe7/pd8vDoziXWvANqvofGcqC4ZFt54IXhpveciZPW04KanLFTCREmlR+0IPvEcYCkj/QSEw+M0Gl5Et4mqecAQJWjgu1uuDLGzfsPN9JsR3ZFSsq/xBwVuYqyEG/FyjmkHhZQZwaJA3bW2gMk8VgD0p+DkaI+lmPtY+KxTynsyoC/z7/Cdf1YYc3K/fHqev1T/mCg7XN1akA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=wkennington.com; dkim=pass (2048-bit key; unprotected) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=ZYwu8rY2; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::631; helo=mail-pl1-x631.google.com; envelope-from=william@wkennington.com; receiver=lists.ozlabs.org) smtp.mailfrom=wkennington.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=wkennington.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=ZYwu8rY2;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=wkennington.com (client-ip=2607:f8b0:4864:20::631; helo=mail-pl1-x631.google.com; envelope-from=william@wkennington.com; receiver=lists.ozlabs.org)
Received: from mail-pl1-x631.google.com (mail-pl1-x631.google.com [IPv6:2607:f8b0:4864:20::631])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jrNKD3P7Hz2x99
	for <openbmc@lists.ozlabs.org>; Fri, 18 Dec 2026 20:54:07 +1100 (AEDT)
Received: by mail-pl1-x631.google.com with SMTP id d9443c01a7336-2f533bc59c2so11617375ad.0
        for <openbmc@lists.ozlabs.org>; Fri, 18 Dec 2026 01:54:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=wkennington.com; s=google; t=1797587645; x=1798192445; darn=lists.ozlabs.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=+I2Ju61BGp4IrMZh1GLHqtwG7KDfSHE4ldKvmeXqGsY=;
        b=ZYwu8rY2IM/AbSXh1AP7HbzlgKZt/XXyUVpkajGbhoOFpcHhs13Zk44oc4PGPYn3gN
         3PNiAb7CQU+Rt4m5FIccxNAyLG1apKsWZyfSTf8UwWMTVHrzSb09XIHGWizlpLlV2B/C
         jiDsHz1pUaYu5MLoL8rXC5NJUE+gCAhKUjLzTRbJC6xj2Mcdef1QNwvNZSIk6xk07SJk
         a7C3dTMaf7+BCNgl9zPAXaTS2g33ykZJGarxjTXYP/xjxJuIgXSfMjhOMPa6w06TW5rn
         0PrRH0YN5j0hGA+XjTHsk58df25aXBQFPXcvGHqQpD1AAPnL5+/mfLLrd83tbs7K+969
         MVPQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797587645; x=1798192445;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+I2Ju61BGp4IrMZh1GLHqtwG7KDfSHE4ldKvmeXqGsY=;
        b=ItIvLQ7Uy9JVThYjxEJm2R9RcItivyBAbN1iOOF6FqPE2CvJNgk7Px4TtIiHqhxhUW
         04xmvepZF8lVkyBRiWe4IwD7jt4pMpahX6rPD3r1cmMkCnsblAruEQxX7OUZIo7xQXnp
         hGuylbJVo2e8MjZMHBD78BBltjUV3atgcvZ6ZRfGJVFDHxW2sq62KwuXavPcJ8cyhhd4
         SNSvW/9eKnLvcYwF3sk9rBqhBi2ifNP5rmNnHBBOBiw9EQHesl/SgI/uUSBJ6fZRwipE
         K4GDA5+demNJccXqPuKDCvNvBxNk8UzVeBhF0Pw9aH65mV3ncg4yDBg/bn8JsHfzowle
         rpUg==
X-Forwarded-Encrypted: i=1; AL+hErHh26hXJqvnxvRO8ggejAQw3ny4YCYgeBLEQsqIOgisV6XAbpwdYobqdtOAVhhsuwZOGEPae/OA@lists.ozlabs.org
X-Gm-Message-State: AB4q+uHixqexFqxB8JqG5KC0aMMubA3zpj4dyoqhaKXxVEfdpgnk5UxL
	1+VnBKcliTl//5pxJO8W1sAxxSZWDky4ra3WsO6PYSxh45A/9ZoAK+bA2+09mUZ6w6M=
X-Gm-Gg: AZFdTZfAPoucAFLxRBdER1AFEer3TMoB6KETlkfpNs2T/ildoewHqKL4h7Kut8q8bG5
	QfvMPCiCdW0UFGiuPdlK+0ha0UL9RF9uwBQVODRNs11+fFGweKmAdat+qN4TjwpytSDd40FgUoW
	e/DIYiP3hnjTissLIEskx3yTCL7ftlL+3qYJcd7c3bwoHcam8qodXWGG+qq9DI+HLwK2w0rCh3a
	L5TtrO79+6FL8OjW/oa5i6dLHy+4pG9Ypu0PD0F+Vnf8plHvOURxynxnGcA1oOfKARkExxZHG/Q
	kBarqz6raL5o4vUSfTF6YV031iOHSZM8fBYCZ/YKYBTGOWO34Hd0RSA+dcvdJMjN2GbgvJuAmdw
	1mdURinbbWNywGeZKPgteiGSO31GWs0hpJa8enbWeM+eE51XoqNG6cuhqG7pFzTh1CU3y7YdIT6
	9/W1RFfotQIKSrrmo+dyll/T0r3bfsS3+nd2VjgiodUMK1ffhk9BEny/4Zfea8DYqUmalY1BMra
	htrgSmbqaYLxDOrRyh0jFnOYikpgDVhKd10J1Jnba5RHzsZZm4uHU+HsSiw4u/Fgg4myQz4oP3N
	AVe5oHK9CGi/Nh0pk+Lem63RQ3QDRGABpsgbdEhsEpcaM1em3+foMQ/B6wVTTvyuK10XLL5P/zb
	6O5HVc7XfBhUuOxwi+4jMIHhhOqM4PTOh1HBe
X-Received: by 2002:a17:902:ce0c:b0:2ef:ef0e:df69 with SMTP id d9443c01a7336-2f56b65f831mr13726265ad.36.1797587644681;
        Fri, 18 Dec 2026 01:54:04 -0800 (PST)
Received: from wak.c.googlers.com.com (115.163.82.34.bc.googleusercontent.com. [34.82.163.115])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509b9adbdsm92605955ad.49.2026.12.18.01.54.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 01:54:04 -0800 (PST)
From: "William A. Kennington III" <william@wkennington.com>
To: Mark Brown <broonie@kernel.org>,
	Andrew Jeffery <andrew@codeconstruct.com.au>,
	Avi Fishman <avifishman70@gmail.com>,
	Tomer Maimon <tmaimon77@gmail.com>,
	Tali Perry <tali.perry1@gmail.com>
Cc: Patrick Venture <venture@google.com>,
	Nancy Yuen <yuenn@google.com>,
	Benjamin Fair <benjaminfair@google.com>,
	openbmc@lists.ozlabs.org,
	linux-spi@vger.kernel.org
Subject: [RFC PATCH 0/2] spi: npcm-fiu: speed up and bound addressed UMA reads
Date: Fri, 18 Dec 2026 09:54:01 +0000
Message-ID: <20261218095403.4156599-1-william@wkennington.com>
X-Mailer: git-send-email 2.56.0.567.gdb80ae8cd5-goog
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
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This two-patch RFC reduces per-chunk overhead and bounds lock-hold
duration for addressed UMA reads in spi-npcm-fiu, without changing
direct-mapped reads, SPIX mode, or SW_CS behavior:

  1. Hoist invariant UMA register setup out of the 16-byte loop in
     npcm_fiu_read(), access the uncached MMIO registers directly via
     helpers under spi_mem_access_start(), and defer ktime_get() polling
     to every 64 spins.
  2. Implement adjust_op_size() to cap addressed non-SPIX UMA reads to
     4 KiB so SPI controller locks drop between chunks and upper layers
     loop across smaller ops.

Sending as RFC ahead of the v7.5 merge window for early review.
Feedback is welcome on whether 4 KiB is a sensible default UMA read cap
and whether the direct MMIO polling helper is acceptable under
spi_mem_access_start().

Target tree: broonie/spi.git for-next (base-commit below;
drivers/spi/spi-npcm-fiu.c is identical between v7.4-rc7 and
spi/for-next).

Runtime testing: tested this exact two-patch revision (without any extra
spi_nor_read() yield patch) on an ARMv7 NPCM7xx board running v7.4-rc7
(CONFIG_PREEMPT_VOLUNTARY=y, SMP) in single-wire addressed UMA mode
(direct read disabled). Verified npcm_fiu_adjust_op_size() ran 1/1/16
times for bs=512/4096/65536 and passed 5/5 SPI-NOR SHA-256 slice checks
against the raw image (64 KiB at 0, 17 bytes at 65539, 65537 bytes at
65539, 131073 bytes at 7012359, and the full 44,630,016-byte rootfs at
5963776), with no ETIMEDOUT or kernel warnings. An earlier pre-split
revision of patch 1/2 paired with the identical patch 2/2 diff also
passed 256 KiB at 5963776 and direct 17-byte reads at bs=1 and bs=17
(8/8 SHA-256 checks) plus kprobe argument traces (addrn=4, dir=1,
nbytes stepping down from 65536 to 4096 by 4096). Not exercised:
zero-length addressed reads, -ETIMEDOUT timeout path, SPIX mode,
direct-mapped reads, SW_CS, and multi-wire UMA reads.

Build testing: compiled drivers/spi/spi-npcm-fiu.o on spi/for-next after
patch 1/2 alone and after patch 2/2 with ARCH=i386 W=1 KCFLAGS="-Werror"
COMPILE_TEST=y CONFIG_OF=y CONFIG_SPI_NPCM_FIU=y under both CONFIG_PM=y
and CONFIG_PM=n (0 warnings), and cross-compiled/booted the full kernel
for ARMv7 (NPCM7xx) on v7.4-rc7 with 0 warnings in touched files. Not
compiled for ARCH=x86_64 or ARCH=arm64.

Tool-assisted preparation: Gemini assisted in porting the downstream
changes, splitting the patch 1/2 helpers, drafting the commit messages
and cover letter, and running checkpatch.pl and the compile checks.

William A. Kennington III (2):
  spi: npcm-fiu: hoist UMA read setup and poll MMIO directly
  spi: npcm-fiu: cap addressed UMA reads to 4 KiB

 drivers/spi/spi-npcm-fiu.c | 165 +++++++++++++++++++++++++++++--------
 1 file changed, 131 insertions(+), 34 deletions(-)


base-commit: 7127d054230cd6f1a73cff7a229bd3cb086f8fde
-- 
2.98.0.rc1.299.g237ac43ce3-goog


