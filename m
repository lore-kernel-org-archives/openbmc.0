Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 078C3606A32F
	for <openbmc@archiver.kernel.org>; Tue,  8 Dec 2026 18:24:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=wkennington-com.20260707.gappssmtp.com header.i=@wkennington-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=Tgd++YKO
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jkS6P1Bj4z2yjq;
	Wed, 09 Dec 2026 05:24:13 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::42f"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796754252;
	cv=none; b=MojbetZl/cf79N1SvCKqnHEVmniJ+pSXcexat9estKrSoSHB6jbj0EhoYAwh+ejD5eKppTNufYDhRKiHl2/FXUxlu1j1GgvWRfPDuagPHqjU8EVw+q+eqDluQFqxVIxH9qro3AHy+SMxVtaVDil4ziBawUf38+hDTRlSJPQedoG8PWTpSo/o9/Bs3GqCJesgyMxrywKkKNKU5rFQcvQQWdooaPwH7DRigb0AzragFyACJV2nE3qkbuh3KF4iLyQG4fAgPtEkueILy2FR6P9bOQe4HmgygtSr0bYoljek3Vy29y2+B1hrCkDg0Wg1ShN6vUJk8Q/82/QgX3dWtDLGlw==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796754252; c=relaxed/relaxed;
	bh=X2kVNyMjXDEQRqNPNaaBVhgCWoxwclcqUNkFbfyXl0I=;
	h=From:To:Cc:Subject:Date:Message-ID:MIME-Version; b=essI0UxHMyaoMcI41qteotz1d280vAt5FhBoPsnMZyHUpoktsjjI228cLDJRwN1JvkK/Akf4BB9Oo1FRxBnP597/D7D/Tft1MQ3krubRqJpwQQO4F5qROBTaQ3Pg44yD3qZkcgZ29bC544TI2RMaLcjtVdl5aVYniVNrLWRu++EaAHOSeBj0uCg4OMxkfv8iCq5PiQj7X1X8ZbcxQwiuVEv7zCRxPYvLESaKeUxm63Mk7B5IddaOFDMCINjnSk+SvWm06srqOwe+/dip+WVBlEPUW39hqOdlQqSYrys+mq+7rKxZ71lCL+E6LSSn04ucRqo/eta3v3EsXuqE3FmFcA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=none (p=none dis=none) header.from=wkennington.com; dkim=pass (2048-bit key; unprotected) header.d=wkennington-com.20260707.gappssmtp.com header.i=@wkennington-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=Tgd++YKO; dkim-atps=neutral; spf=none (client-ip=2607:f8b0:4864:20::42f; helo=mail-pf1-x42f.google.com; envelope-from=william@wkennington.com; receiver=lists.ozlabs.org) smtp.mailfrom=wkennington.com
Authentication-Results: lists.ozlabs.org; dmarc=none (p=none dis=none) header.from=wkennington.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=wkennington-com.20260707.gappssmtp.com header.i=@wkennington-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=Tgd++YKO;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=none (no SPF record) smtp.mailfrom=wkennington.com (client-ip=2607:f8b0:4864:20::42f; helo=mail-pf1-x42f.google.com; envelope-from=william@wkennington.com; receiver=lists.ozlabs.org)
Received: from mail-pf1-x42f.google.com (mail-pf1-x42f.google.com [IPv6:2607:f8b0:4864:20::42f])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jkS6L4hy7z2ySW
	for <openbmc@lists.ozlabs.org>; Wed, 09 Dec 2026 05:24:09 +1100 (AEDT)
Received: by mail-pf1-x42f.google.com with SMTP id d2e1a72fcca58-8e07f81c279so99783b3a.1
        for <openbmc@lists.ozlabs.org>; Tue, 08 Dec 2026 10:24:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=wkennington-com.20260707.gappssmtp.com; s=20260707; t=1796754247; x=1797359047; darn=lists.ozlabs.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=X2kVNyMjXDEQRqNPNaaBVhgCWoxwclcqUNkFbfyXl0I=;
        b=Tgd++YKOTFxxWQgWANBFx08At+1uZ47quVMQwJfyDZiBUavFQar49XNqK/mp8MCYba
         5CJwnDbM+0hNITuMozyXjbE4EYddOTJacugVeMfcINGTVA2rkKfJ4fOXF8p2xDf/Pbj+
         Ck60grTaFpqYwvb+RH2qFcDsvlRyGC/KMRb82ana05xwKqbgt/sc2psiWeUXX9jQ1M9q
         GoqI2HnpmwVgwoBuk4ig0+MJNH6CYFMl31F65mauai1k9NTVD5iJ+sH1bXgbtM19rkCX
         1RRWFKuXSTkwbulOTCV0V6ds5XJz7RBIxcqU9FY6O2AjButD8bT0MBSfy0fPzbRPleKZ
         meWg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796754247; x=1797359047;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=X2kVNyMjXDEQRqNPNaaBVhgCWoxwclcqUNkFbfyXl0I=;
        b=B4Y3+ZQvYtjdKZ//83xShoXV/Z8oLtmcWrQhuFLG64lGiNU0I3wnr+Zp0GWrA3D2w5
         1Cb/XjKV3xfQ3B2hp7aQU8YdyaMkiMJblSXhxbAqehDSqoF/YHKs2vGomqw960aDC9T9
         NITcwqR0M/a8tmo+rj+FAKt2f5IZJZtFVj79IOeiIlibCshURjWe/W4x6DDRCNbdpV5C
         Up3RqPvYJMQAZoLHrJcvmI0B+Ilme/pVLZh39/djKDpYt95Ngp1bmm9nVzJaf1BoiD5j
         0ZednSRwBuwz39JCb7h36NdC4GgZoUvB3r7o+BxtNXVqhCHJJ+n21fb9YBABYsNSh0HY
         RBvQ==
X-Forwarded-Encrypted: i=1; AL+hErHJ7pn5CoUB+yklLRS2vntJfzHjQw9Q0eVimTyccBR5XXLtzR8ro5QUzAs/Hu2/kudEhjmeaAT4@lists.ozlabs.org
X-Gm-Message-State: AB4q+uHwtZKb5QNO+pGQfxxjKmmU0jmF9AB436MsSDL8TK8z62kKTbZU
	nFcktbzNcc6s/2ebzHUMyypsl1ZKBfdvRKDKP/jLQ37gp74UuNwJq3X2xbx7lbil5rM=
X-Gm-Gg: AZFdTZcvIaecgZBCMkRpF7pGyNgKTdv12aYPz8ENMiEiO5l1DtvWMb2j05NfSP2TKaN
	JCsIK8jtgKZU5Ot9KX/R4X69U/WB6zH1Ui0JhNX0pb+Rpha1tjCDqJRZGYsuwJn4epzQkhjXGvq
	D/XLeONXoh1RwfoDlYBpsQd9EM7l6Vfa1bvWTz/O0UYeCbBulQigYhVNmgki4iRO+hBiEgfnAsz
	PFleP7ngJvRA7UgmNN9kx5uU1OUH7ucAmOvHIeTn9wtcoGB6t6LPyRbzV+Bycb5Ptfcz+hR+9Nm
	T/cYq0SHQrq/SB7AEzkbMtr/YpJbAVFTJJWvLb8IAHAIGCB4tuCpn9JYTsE8VSw96Zqh6DNtN/t
	7r9UjV1Ys8GcdlzHVA8tn7DDFaOBJ3T3Xm4aZO7UTZeBOut933XsKjgfyKQhI+J382q1ox/5Ea8
	id6Q21Z+fRE9cX6QQl+bwSYrMBCzJTOW26/PrdB1dd2KiaKUhhJSsAzA83lePdFfPbFCz0N3DM2
	ws8fn6aVZ4SS4LLCZXgVo2EEhCtZuF95IdMWEtk5jccdZgf7uiP+VryhwB0cVJYflhoymwiToiB
	fUtqOs7lXfRuGyAW5n1WaZ9F5okEUktiST5HXHGprLkReCZruYfmEYz+/n07LEk2dtpb6wCXxC7
	CN9N0LWQ8ylUJMA==
X-Received: by 2002:a05:6a00:8012:b0:89f:7ac5:9d4f with SMTP id d2e1a72fcca58-8e4fb5bc1e5mr410753b3a.2.1796754247010;
        Tue, 08 Dec 2026 10:24:07 -0800 (PST)
Received: from wak.c.googlers.com.com (246.21.127.34.bc.googleusercontent.com. [34.127.21.246])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e4f88fcef6sm231503b3a.1.2026.12.08.10.24.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 10:24:06 -0800 (PST)
From: "William A. Kennington III" <william@wkennington.com>
To: Corey Minyard <corey@minyard.net>
Cc: Joel Stanley <joel@jms.id.au>,
	Andrew Jeffery <andrew@codeconstruct.com.au>,
	Ryan Chen <ryan_chen@aspeedtech.com>,
	Billy Tsai <billy_tsai@aspeedtech.com>,
	Avi Fishman <avifishman70@gmail.com>,
	Tomer Maimon <tmaimon77@gmail.com>,
	Tali Perry <tali.perry1@gmail.com>,
	Patrick Venture <venture@google.com>,
	Nancy Yuen <yuenn@google.com>,
	Benjamin Fair <benjaminfair@google.com>,
	openipmi-developer@lists.sourceforge.net,
	linux-arm-kernel@lists.infradead.org,
	linux-aspeed@lists.ozlabs.org,
	openbmc@lists.ozlabs.org,
	linux-kernel@vger.kernel.org,
	"William A. Kennington III" <william@wkennington.com>
Subject: [PATCH 0/5] ipmi: kcs_bmc: Fix probe, remove, and unbind handling
Date: Tue,  8 Dec 2026 18:23:59 +0000
Message-ID: <cover.1796754196.git.william@wkennington.com>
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
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series fixes probe, remove, and unbind handling in the BMC-side KCS
drivers. The problems were found while making it possible to unbind the
NPCM KCS device at runtime and have the hardware stay quiet afterwards.

Patches 1 and 2 fix the kcs_bmc core. Both device drivers request their
shared IRQ before kcs_bmc_add_device() initializes kcs_bmc->lock, and a
failed client add_device() leaves the device on kcs_bmc_devices with
earlier clients still registered against memory that devres then frees.

Patch 3 fixes the Aspeed probe ordering and adds the missing unwind when
kcs_bmc_add_device() fails, including the OBE polling timer.

Patch 4 makes the NPCM driver quiesce the whole channel (KCSnCTL, KCSnIE,
KCSnIC, KCSnST, and a pending KCSnDI byte) before requesting the IRQ and
on teardown, and frees the shared IRQ in remove() instead of leaving it
to devres.

Patch 5 fixes a use-after-free in kcs_bmc_cdev_ipmi. remove_device()
frees the client state right after misc_deregister(), which does not
wait for open file descriptors, so a process holding /dev/ipmi-kcsN open
across an unbind keeps operating on freed memory. The state is now
refcounted, and file operations return -ENODEV once the device is gone.

Testing: the series builds with W=1 on arm64 with both device drivers
and both client drivers enabled, and was booted on an arm32 NPCM730G BMC
(v7.4-rc6, base 36727e33dc6a) where KCS channel 1 shares its IRQ with
npcm7xx-lpc-bpc. On that board we verified:
- Normal host-to-BMC IPMI traffic over /dev/ipmi-kcs1 before and after
  unbind/rebind.
- Sysfs unbind of npcm-kcs-bmc clears KCS1CTL IBF/OBE IRQ enables and
  KCS1IE (to 0x00), preserves SMIPOL with inactive output levels in
  KCS1IC, sets KCS1ST to ERROR_STATE with SMS_ATN cleared (tested with
  SMS_ATN set before unbind), detaches the shared IRQ handler cleanly
  while npcm7xx-lpc-bpc remains registered, and causes zero BMC IRQ
  activity when the host attempts KCS transfers while unbound.
- kcs_bmc_cdev_ipmi (patch 5): -EBUSY on second open, -EINTR on a
  signal-interrupted blocking read(), ioctls and close/reopen, unbind
  while /dev/ipmi-kcs1 is held open (blocked read() wakes with -ENODEV,
  blocked poll() wakes with POLLHUP|POLLERR, post-unbind read/write/ioctl
  return -ENODEV, close() frees cleanly, rebind restores /dev/ipmi-kcs1),
  and 20 concurrent close()/unbind + rebind race cycles (run both under
  live host KCS traffic and while quiescent) with zero kernel warnings.

An earlier 5.15 prototype of patch 4 was also tested on an NPCM845
board. Patch 3 (kcs_bmc_aspeed) is build-tested only, so testing on
Aspeed hardware would be appreciated.

Not addressed here: nuvoton-common-npcm7xx.dtsi maps lpc_kcs with a
0x40 byte region, which puts KCS3IE at offset 0x40 one byte past the
syscon regmap range. That predates this series and needs a separate
devicetree fix.

William A. Kennington III (5):
  ipmi: kcs_bmc: Initialize device state before requesting shared IRQ
  ipmi: kcs_bmc: Roll back registration on kcs_bmc_add_device() failure
  ipmi: kcs_bmc_aspeed: Mask IRQs before request and unwind probe
    failure
  ipmi: kcs_bmc_npcm7xx: Quiesce hardware fully on probe and remove
  ipmi: kcs_bmc_cdev_ipmi: Refcount state across open files on remove

 drivers/char/ipmi/kcs_bmc.c           |  14 ++-
 drivers/char/ipmi/kcs_bmc_aspeed.c    |  43 ++++---
 drivers/char/ipmi/kcs_bmc_cdev_ipmi.c | 157 +++++++++++++++++++++-----
 drivers/char/ipmi/kcs_bmc_device.h    |   1 +
 drivers/char/ipmi/kcs_bmc_npcm7xx.c   |  73 ++++++++++--
 5 files changed, 234 insertions(+), 54 deletions(-)


base-commit: 36727e33dc6a7655d52370afb22696a0b418d70c
-- 
2.56.1.987.g2ec0ab4260-goog


