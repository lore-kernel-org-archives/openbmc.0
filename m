Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F67E606A32D
	for <openbmc@archiver.kernel.org>; Fri, 18 Dec 2026 09:54:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=djmOXiNq
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jrNKG6jCBz2xSN;
	Fri, 18 Dec 2026 20:54:10 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::632"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797587650;
	cv=none; b=RnmLodS7oYq5fKJEMtxgeiiQexBKsU6VgRnkHUbZ/XGMThjD4223vQhfiOAxitKXsl6fsO3AwtB0wLf6AxUvCYoUQKNHivphnTFvuxqpPYHgvxUyL7SkPu77xiieXiKo/Zs2MtZAvgmrahkX5z/vIPkVzoKOfDfSdWgyiEJ299Y+flSs/6yHx0P4h/T8l1QtAwQaO5TNEfKLH4SmFh/TpyQfoD8aoVXd/wynuYeGWjOps5pQs2i9QJvIUjFoJq2Zs849hqRBvJ8nYquC4b9Xcv7s0XX2iVMHjlMHzNaig6QRoD7vWWMoAM/t+rl5Nka/Eo5N4XYTiDwV5B8gYZr88w==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797587650; c=relaxed/relaxed;
	bh=s0h0Hy44vduNOkxzDDh5pcnbM0hbsA0DHzLzA34tCNY=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=fTUIO7E2nodQQX8Hd4oy2uO+bBW/HAGCUZpExzwSKT1Udr5Ms8jNi994PJfBRWoW7TpToIs8SQ40/z1KYf8HWfKoV6sDwejW5xxl93YKvgy4kTEUGQFLQNl2YeS97cHxK4FQZp73V944eMBvcWdqb1YrDpkuq5mvse0jmmietf0hRxHtxFUqgDHIipbVe6xnBY2g9D6BIgzeyodiMsJKuldM/4+JMUFkMt1e5VeqoMvyQuIjWzOEnROHdsuClCRGukSENMMN8+mkaZJlsRqGU8ZV3D4g5Gs6I45uZzishtAlHVl/4B/Lq8H9BEq2Wb4wPwW/SGNsrPYGllWQKvQWlA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=wkennington.com; dkim=pass (2048-bit key; unprotected) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=djmOXiNq; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::632; helo=mail-pl1-x632.google.com; envelope-from=william@wkennington.com; receiver=lists.ozlabs.org) smtp.mailfrom=wkennington.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=wkennington.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=djmOXiNq;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=wkennington.com (client-ip=2607:f8b0:4864:20::632; helo=mail-pl1-x632.google.com; envelope-from=william@wkennington.com; receiver=lists.ozlabs.org)
Received: from mail-pl1-x632.google.com (mail-pl1-x632.google.com [IPv6:2607:f8b0:4864:20::632])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jrNKD3Qrdz2xF8
	for <openbmc@lists.ozlabs.org>; Fri, 18 Dec 2026 20:54:07 +1100 (AEDT)
Received: by mail-pl1-x632.google.com with SMTP id d9443c01a7336-2f04bea9a93so14080825ad.3
        for <openbmc@lists.ozlabs.org>; Fri, 18 Dec 2026 01:54:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=wkennington.com; s=google; t=1797587646; x=1798192446; darn=lists.ozlabs.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=s0h0Hy44vduNOkxzDDh5pcnbM0hbsA0DHzLzA34tCNY=;
        b=djmOXiNqj6l7nSiWA2XIIduLNqA42iIZ8VWVLBTbs1FneQ5FNk8vVKVy9u8BRLyERN
         u49PR/V6907CXoitpfLcEdkOErOpIvVtziWKOEiAJJfbSzzcls5ujEkoYrcWuMFqgHTk
         QxSr0TeJLhqaarbQK1O4BOS6u1YPDhMUS+KyJdUYtmk87vFfT39q+MRdcE/tstoEscQz
         G2WiObQunwwU+HH4w96wAIubwPlQm8GlCqs4l3xnRarOGOXCbDzkFxjSLFG48J2nGeOh
         sarw9y/kc8qlagpda7ocbycyezuef9uBFKZ7BR8xJ3RMrau6LWAAcVsmYapQQNapI1ae
         uk0Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797587646; x=1798192446;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=s0h0Hy44vduNOkxzDDh5pcnbM0hbsA0DHzLzA34tCNY=;
        b=tsRr74ZQ73oUpXNLIrI1iXT2oaQCoWgJg8BTv06tISrqMcqLwSIg/7hT4WVQuYu+F+
         ZcHfW4A2vCfXS5U105nhwdzX20AMeNT9QscNdQS2crxhr/r0qzk4YWg5JlbwjCv9Votb
         bbkInadXt6OKe4MIgjbNeR94t6PofZqKr+MBLlZIQL/8K2LSbj4T0g0Dje+dU6rnRLqr
         nudMHc6xaMfWV+AEK4AdHARgKLNhyqxNmA+cKTr7lbwbSyO+CKHNntW6s0VqnH7n+a2S
         zBd8gghmu/Iys/G6GVURUm9JzQmngbGyeWBKhQMGLlYVlY04M99DruF+agrUikFsCaN0
         y/vw==
X-Forwarded-Encrypted: i=1; AL+hErG87OMIi3p4z3Pfosc1DjZSjQNaZAmDPHiVRoGBy9K3Q0ZJeMMmTwdh3Rt357EXqcdwooMoKY0o@lists.ozlabs.org
X-Gm-Message-State: AB4q+uHQnBZse/owDACYwvjYJdommR20umXfuap0xhnMtTh0XCyI818B
	ATCldAOp+M10sX0FRwr3ckuGW8Xqez0IkzPpBFqT5lkhAbjY1TjuqZbNryRiIff6M4Q=
X-Gm-Gg: AZFdTZdgkrB0+KdeJou3CurPMWeCKQi9ojyuhWFGTmdnTur3ByzZUJ9yUqCbKugIa7U
	94NrHzxbPwlyWPeTriKm9QELOU8aCaXVDdhUErWmhxzT7eGZ75YhBuukQlLOkUjZwGzi+nOj8WK
	dmmws71aA1/cule/My3aM9nq6eK3oqxA8mcVvW7KOaU6w2/gPyElwhydXwy5S6fsEiEekZWGukU
	kT7MGzJQhv9wj8qdeKmdd+0BU/q0ttJvQyLtZ3rlofXzJ8ehK9SVHE9r9PpCqxHYezJyE5B7Ekx
	qPJ/JYMJMTWMZuVCyBD+gB5pGuDvZFjRk70Ly0zHQ5tEILjMcxYkU1G/O7wSvi+v+k5gMgySTct
	CoACHYLMjZnzdlll4huoaFE1ouzeOupNRfp7lNx/VR7PBRU/IRzck03hWwAW8qC6gYtPiJcF2fn
	btrq4FXVlGsD3YEBUwtIsidr4nrdcsvlGwug9me8uf0qpAGJtr8FdFBzLzoZWaEiiTjdmqPGaW0
	YCFBlwVBORGypZKGg7utQsnpDXeFFqArZGm8menkqJoQvbQssgWCXaskZ9NtbSQy9YGWLYXwSGI
	OGGTjupL6wv6x0dOb9miwJQHBwCcM2qFkO9Xq3h5sPHdPPEdmPt/iaTiGskBUQ+ll6fjtD1jx+g
	k8nfu6460RUeI72b8wHTZwfWDj6NdwSJtqG0mD2RgYhHu88hTlsVPy/9f
X-Received: by 2002:a17:902:d4c6:b0:2ed:3c61:bb83 with SMTP id d9443c01a7336-2f548b6e95dmr45445045ad.16.1797587646002;
        Fri, 18 Dec 2026 01:54:06 -0800 (PST)
Received: from wak.c.googlers.com.com (115.163.82.34.bc.googleusercontent.com. [34.82.163.115])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509b9adbdsm92605955ad.49.2026.12.18.01.54.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 01:54:05 -0800 (PST)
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
Subject: [RFC PATCH 2/2] spi: npcm-fiu: cap addressed UMA reads to 4 KiB
Date: Fri, 18 Dec 2026 09:54:03 +0000
Message-ID: <20261218095403.4156599-3-william@wkennington.com>
X-Mailer: git-send-email 2.56.0.567.gdb80ae8cd5-goog
In-Reply-To: <20261218095403.4156599-1-william@wkennington.com>
References: <20261218095403.4156599-1-william@wkennington.com>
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
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When direct-mapped reads are disabled (desc->nodirmap),
spi_mem_dirmap_read() falls back to spi_mem_no_dirmap_read(), which calls
spi_mem_adjust_op_size() before spi_mem_exec_op(). Without adjust_op_size,
a large UMA read (such as 256 KiB) executes in a single npcm_fiu_read()
call, busy-polling across thousands of 16-byte transactions while holding
ctlr->bus_lock_mutex and ctlr->io_mutex for the entire transfer.

Add npcm_fiu_adjust_op_size() to cap addressed SPI_MEM_DATA_IN operations
outside SPIX mode to NPCM_FIU_MAX_UMA_READ_SIZE (4096 bytes, 256 UMA
chunks). Direct-mapped reads (!desc->nodirmap) do not invoke
spi_mem_adjust_op_size() and remain unaffected; SPIX mode, unaddressed
reads, and writes are unchanged. Callers such as spi_nor_read() already
loop on short returns, allowing controller locks to drop between 4 KiB
chunks, while spi_nor_read_any_reg() only reads short register values.

Signed-off-by: William A. Kennington III <william@wkennington.com>
---
Notes:
- Target tree: broonie/spi.git for-next (drivers/spi/spi-npcm-fiu.c is
  identical between v7.4-rc7 and spi/for-next). See cover letter for
  series summary, build details, and tool-assisted disclosure.
- Runtime testing: tested this exact diff together with patch 1/2 (and
  without any extra spi_nor_read() yield patch) on an ARMv7 NPCM7xx
  board running v7.4-rc7 (CONFIG_PREEMPT_VOLUNTARY=y, SMP) in single-
  wire addressed UMA mode (direct read disabled). Kprobe on
  npcm_fiu_adjust_op_size() recorded 1 call for bs=512, 1 call for
  bs=4096, and 16 calls for bs=65536 (an earlier v7.4-rc7 run with this
  identical diff and the pre-split patch 1/2 also logged addrn=4, dir=1,
  and nbytes 65536 down to 4096 in 4096-byte steps), and all 5/5 SHA-256
  slice checks (including the full 44,630,016-byte rootfs) passed with
  no kernel warnings. Not exercised: SPIX mode, unaddressed reads,
  writes, and direct-mapped reads.

 drivers/spi/spi-npcm-fiu.c | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/drivers/spi/spi-npcm-fiu.c b/drivers/spi/spi-npcm-fiu.c
index 7ac4cb773299..6811f34d34b5 100644
--- a/drivers/spi/spi-npcm-fiu.c
+++ b/drivers/spi/spi-npcm-fiu.c
@@ -189,6 +189,7 @@ enum {
 #define NPCM_MAX_CHIP_NUM		4
 #define CHUNK_SIZE			16
 #define UMA_MICRO_SEC_TIMEOUT		150
+#define NPCM_FIU_MAX_UMA_READ_SIZE	4096
 
 enum {
 	FIU0 = 0,
@@ -762,7 +763,22 @@ static int npcm_fiu_setup(struct spi_device *spi)
 	return 0;
 }
 
+static int npcm_fiu_adjust_op_size(struct spi_mem *mem,
+				   struct spi_mem_op *op)
+{
+	struct npcm_fiu_spi *fiu =
+		spi_controller_get_devdata(mem->spi->controller);
+
+	if (!fiu->spix_mode &&
+	    op->data.dir == SPI_MEM_DATA_IN && op->addr.nbytes &&
+	    op->data.nbytes > NPCM_FIU_MAX_UMA_READ_SIZE)
+		op->data.nbytes = NPCM_FIU_MAX_UMA_READ_SIZE;
+
+	return 0;
+}
+
 static const struct spi_controller_mem_ops npcm_fiu_mem_ops = {
+	.adjust_op_size = npcm_fiu_adjust_op_size,
 	.exec_op = npcm_fiu_exec_op,
 	.dirmap_create = npcm_fiu_dirmap_create,
 	.dirmap_read = npcm_fiu_direct_read,
-- 
2.98.0.rc1.299.g237ac43ce3-goog


