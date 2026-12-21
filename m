Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1223606A334
	for <openbmc@archiver.kernel.org>; Mon, 21 Dec 2026 08:00:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=07P1D0dX
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jt9fV3D5Mz2xmk;
	Mon, 21 Dec 2026 19:00:18 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::429"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797840018;
	cv=none; b=an3UQBPWr4n4Q3k5wJciw15Dtql6Em8aGW0owXwPut4qTtEbRL2OyQCOg9hMWOvxqtfJl6M7rlOfvbM3O1fDzsyAiKTbdvWv0/q17lS5rUOgCz4+USqxuz6j2unEHCBsJazeR2BRj2/NXj3h1d/FDhuB50JuJsG2rReMniZzU2ZXfRVD5R4IzKBk5e+Zf7iT8ioNeIaQOlL5ddQdIZw3DvOX1BxKsX8Vz2lNqpZiHDZX+mC7tbNZItjIBlHbO6s/8ciVaUpLaLmRNQICYklu/1LZCP5aTSBd1S+C3Fnl0SYHHkt2NiHqQD1Vyn/t6zTIwEcF3Ggcny5/IwYWfPpEcQ==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797840018; c=relaxed/relaxed;
	bh=QmL/YDIizoLnxlcwVCZ+T5Bdrw7Itg7OzEQYWgaioX4=;
	h=From:To:Cc:Subject:Date:Message-ID:MIME-Version; b=eJrHqWLbxyCmMjQPz5YdLZCurZL6tQvy4U8E8QV3twdZqiYxJDH3/5m/ES9JozN/bcq5jOu6Q/K0C8P7qz0nk4OHiIxPtrt8j77DwqPwxSKSyecgh5mMAJ5mEmT9iNUl/lHORESrsk5nR4LhjcDyS2/HBmuUTJVpJInzPgya1LEG6d9/rFOXqPSoQ34T394J/us9BiU1iO96Y5F33Cne+RjYpvHbCD2VMLoq1jdx8Rz+jzH+PCXF5NrJL+IxOz/kIAwVPQomzUeiQ+mRD+iYSpDvlTfI8TSFD/0l4w8kUbBRgKI+l85nUVMy6ODN87ddTGTfjgN0ZtU0dcG50fyzzg==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=wkennington.com; dkim=pass (2048-bit key; unprotected) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=07P1D0dX; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::429; helo=mail-pf1-x429.google.com; envelope-from=william@wkennington.com; receiver=lists.ozlabs.org) smtp.mailfrom=wkennington.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=wkennington.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=07P1D0dX;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=wkennington.com (client-ip=2607:f8b0:4864:20::429; helo=mail-pf1-x429.google.com; envelope-from=william@wkennington.com; receiver=lists.ozlabs.org)
Received: from mail-pf1-x429.google.com (mail-pf1-x429.google.com [IPv6:2607:f8b0:4864:20::429])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jt9fS578tz2xM9
	for <openbmc@lists.ozlabs.org>; Mon, 21 Dec 2026 19:00:15 +1100 (AEDT)
Received: by mail-pf1-x429.google.com with SMTP id d2e1a72fcca58-89d6bd67045so1293622b3a.0
        for <openbmc@lists.ozlabs.org>; Mon, 21 Dec 2026 00:00:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=wkennington.com; s=google; t=1797840013; x=1798444813; darn=lists.ozlabs.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=QmL/YDIizoLnxlcwVCZ+T5Bdrw7Itg7OzEQYWgaioX4=;
        b=07P1D0dXRWfYq2U4DKGzSTEeBoblrcYSgpWB/XlF0fbrZuXPbDm4ZZWt3d7R2RBXfv
         /QgHtZ2+fSiGX14WLGnXNhUuLf0I9Qwnp0umPDMuLsXW7GpHy0AmMQot90wZvua6iZhH
         5izH8NDA80ckZTc8Rrx7KnefX9fh8jCM9nZ3HzAoQo1nNKfbj/fSfKUW1R4pMRWK9UVi
         fl66JgKdOGkW1gDLgqPd22Tjbk+eUtgOYDXya/dSlrA0jPkyAVKqoikVjcwi3qVcQ6eT
         MRv2Gln0iOhwqXiTAkl0DzcagUWVG0mTREKm0BjBl+hZ0Ebb708vffM2i/1R2xKTs0nA
         aiOw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797840013; x=1798444813;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QmL/YDIizoLnxlcwVCZ+T5Bdrw7Itg7OzEQYWgaioX4=;
        b=gqEjWduuVR7dZ0Dqm2GvpBr2I2aHAfXAAb+UcYTIZt/Vehyr2Kk9lDGBVlVwDySSG6
         knN8k1MV9M8b6B+2xRUayUVo1pPxL+sPmPa4ppoaq6YYXfLlKqGyEAJm+o7m7DX7gl39
         Z5e2C4S4/8MVE8YGiW54Q1pGoSmfWSK0m1pOYaDYHbxr6izQKVeyPGPsaskqlV9lxtdK
         4qgfC43GtnkmP+C5F9RtPTHaiY26Sy8RoTYZ8zJ8aHcN6vLkLAeiF7idmL4dGr+zcLe+
         nbPTAZPS1JrGdCHT78gdrrEZscdXFv8cZPJecLHPPRgT/uYrZOp/3Z6806Ow/GZR+GwD
         pZaQ==
X-Forwarded-Encrypted: i=1; AL+hErE8HGzapPczx3Af+PPrS3UW9IMXqUNm0/va/8cwAcdD8wDw4KOf+uSobkHaalBpfNWfHurAHeqy@lists.ozlabs.org
X-Gm-Message-State: AB4q+uFRsnfxt/ksIIevfU/htIlVjoXBbxKP0RknS/8mkla+lnQlHtnV
	rYehmxTiWqCkGsF1jAfY2EjVsTxdknwN/M+7EwiWvT6uU8KCXGc7azJccskpYaPb2WE=
X-Gm-Gg: AZFdTZfRVNGszLInhsmhgd61v0J3V0u888LXjwsNBggu+VuqcdxZXNkuA1uFg5juaRv
	O4mvUM7pGdyRJ6skve5Np1/H6RcVbk89WXyCEfxq2MKOHJO2V8OJ5esIulwVl8NQCBiebqLlRhN
	OkBIHtFj80PlBzFN8DP97hedNCBC/IJVjpbK45gzwP7fFnMFP2kEYxBmBEaJ1qxMIe/5JwfM+1k
	W0e7CQO5FOc9leF1o98i5SW+RJhAgVB98JICKjo3EQ1fBXiLguqidRYaq3QuZw9T0+E5XtRrMMt
	IvRnEYzaRT5pWsfm0xaT741FxjOHeDqbIV2venKWAp9+69cllaTmLOBdNPLY98vufRFz7gkcpVD
	CRLB+kaTgKrUUmTrnXNRnVSRkyai1g81CFhKfOXwjIYOcUZap7JDSiVk1b0TTF9JnrjMYhtT15Q
	fHDMwGA6qRx2WiOIgW4A4uspqdWGuxxQN/09poNOO6+6Z1LLcLcfDgyUMvroMOU86pePiozkOoU
	TcknBXW6XWJqy83O25IETCJSEKhVpofZr5F6SBC7zYhOl5auRQkzcUSv48GRSUMXPbg7fD5Hxw1
	1m00EpYcun+Esh8nwNU0nviNZ39AYoACIOcWMMd6KVxWJUxKZPtijHw5OhO2EiQYK2/4R954EXU
	TxVpDLaKAI+NKEnSsciTjuwF/+ePzSS0kYRs=
X-Received: by 2002:a05:6a00:190f:b0:8f2:3760:675d with SMTP id d2e1a72fcca58-8f240b7f399mr4312278b3a.19.1797840012603;
        Mon, 21 Dec 2026 00:00:12 -0800 (PST)
Received: from wak.c.googlers.com.com (115.163.82.34.bc.googleusercontent.com. [34.82.163.115])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f246287a43sm4824275b3a.43.2026.12.21.00.00.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 00:00:12 -0800 (PST)
From: "William A. Kennington III" <william@wkennington.com>
To: Chia-Wei Wang <chiawei_wang@aspeedtech.com>,
	Ryan Chen <ryan_chen@aspeedtech.com>
Cc: "William A. Kennington III" <william@wkennington.com>,
	Joel Stanley <joel@jms.id.au>,
	Andrew Jeffery <andrew@codeconstruct.com.au>,
	Kevin Chen <kevin_chen@aspeedtech.com>,
	Chin-Ting Kuo <chin-ting_kuo@aspeedtech.com>,
	Joe Wang <joe_wang@aspeedtech.com>,
	u-boot@lists.denx.de,
	openbmc@lists.ozlabs.org
Subject: Plans to upstream remaining AST2600 fixes from AspeedTech-BMC/u-boot?
Date: Mon, 21 Dec 2026 08:00:11 +0000
Message-ID: <20261221080011.3505787-1-william@wkennington.com>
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
X-Spam-Status: No, score=-9.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Chia-Wei, Ryan, Joel, and Andrew,

We are looking at migrating our AST2600 BMC platforms off openbmc/u-boot
v2019.04 onto upstream U-Boot main. Comparing upstream U-Boot next
against AspeedTech-BMC/u-boot (aspeed-master-v2023.10), most AST2600
drivers are already upstream, but a few early init and SDRAM deltas are
still only in the SDK tree:

1. arch/arm/mach-aspeed/ast2600/lowlevel_init.S:
   - Fixing SCU_HWSTRAP1 offset (currently SCU_BASE + 0x510, which is
     HWSTRAP2, instead of SCU_BASE + 0x500; affects timer_init and the
     eMMC check before FMC50[1]).
   - Remaining A1/A3 init synced from v2019.04 in 9ba828fc5e, 0f45281acf,
     9d7a2b123c, 88aa595c9f, and f8af74d730 (SCU040[18] PCIeRC/E2M reset
     on AC power-on, A3 UART1 routing, debug path disable, vault key
     write protection, and USB port B device mode/PHY clock).

2. drivers/ram/aspeed/sdram_ast2600.c:
   - DDR4 arbitration/grant/priority register updates in ffdd5528a0
     (ddr_max_grant_params, arbitration_ctrl, req_limit_mask,
     req_high_pri_ctrl, and regs->config).
   - DT-based ECC configuration from e971d16ae7 and fc48a99735.

Are there plans to upstream any of these to mainline U-Boot? If not,
would you be open to us helping upstream the fixes (either new patches
for the SCU_HWSTRAP1 bug or forwarding existing SDK commits with
original authorship and Signed-off-by preserved)?

Thanks,
William

