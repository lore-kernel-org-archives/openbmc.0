Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 143B2606A31A
	for <openbmc@archiver.kernel.org>; Sun, 13 Dec 2026 01:03:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=K5CrJ7aq
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jn4mw0zSzz2yr0;
	Sun, 13 Dec 2026 12:03:12 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::631"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797123791;
	cv=none; b=Md+dJILQ9u164tdYjmxdhTwOsr4s0rQxR5iK7r4YKd4UyGbL/wSUU6e3hab/iz479QpRcQB94mLyrfwGZs5j9nmC+DlqnScdU3BaaY0TTRAYqNCizxboOHh5RIQJTyyRAY6dSqWlsJoeoHzqUzKisj/j92rdS2u1OSTZroZaUV/fWPSIg9YlOhjL1PixuMJrcZx87GvldXMlQspOTLAQUb8aPY9MhUpqrDd1v4TqZTkYNnNB1Kb8b2Zs67D6lGQiFv0u7Wowu8xEpmdBVzdlx9mmL8HcFZwx7hwUHnYq9DoWsSlcuAZRQ8tzCX7wRjzvzrTkakBb9KNO4nah0WXG5Q==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797123791; c=relaxed/relaxed;
	bh=HkfLnPxcSVkk8koBgQLft/YZH9vb/uYMBiK1P1uu7BU=;
	h=From:To:Cc:Subject:Date:Message-ID:MIME-Version; b=eL1ObuNKWoEKz8pBxsyNfYw1/SfZlsd9m957+emhl4xB3v/lj7NT4nX9Kz+8qv5YzAJV1dlI4Xn7uIODEZvA5VsUaFCCB19T+IIVvebgH72z2tjeJlQvS5pBhkEnVjtlnbUDWAhqMUITpaxTMZwNJCFiRPzNByZ2+RqOOGSlfkWrOLY4TNn88DmuxZRodGLdXoAfm/6jINVuK75a+mE+H28W/d5TZF/KCBqY5ATC3tHeaAzCo9zOqrfj6cgiPigPOQ+Op/1FUtyJasUtFONT55It73y0uDY6K5iLiYU/3bA5aVI6P9HC5OQ2curb8aVHA3ZBmqmX3wiadauqztP5Dg==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=wkennington.com; dkim=pass (2048-bit key; unprotected) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=K5CrJ7aq; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::631; helo=mail-pl1-x631.google.com; envelope-from=william@wkennington.com; receiver=lists.ozlabs.org) smtp.mailfrom=wkennington.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=wkennington.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=K5CrJ7aq;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=wkennington.com (client-ip=2607:f8b0:4864:20::631; helo=mail-pl1-x631.google.com; envelope-from=william@wkennington.com; receiver=lists.ozlabs.org)
Received: from mail-pl1-x631.google.com (mail-pl1-x631.google.com [IPv6:2607:f8b0:4864:20::631])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jn4ms6YfGz2xjN
	for <openbmc@lists.ozlabs.org>; Sun, 13 Dec 2026 12:03:08 +1100 (AEDT)
Received: by mail-pl1-x631.google.com with SMTP id d9443c01a7336-2f05b465cd1so12540975ad.3
        for <openbmc@lists.ozlabs.org>; Sat, 12 Dec 2026 17:03:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=wkennington.com; s=google; t=1797123786; x=1797728586; darn=lists.ozlabs.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=HkfLnPxcSVkk8koBgQLft/YZH9vb/uYMBiK1P1uu7BU=;
        b=K5CrJ7aqXC5Kfjh51s5o0qJ1Ep37yqcQQNUuhJPdgCtVBLgA1KY6D+y0wEXkyfM5ks
         EJa1EgOhfNjMsl3x0+ma2phzZuCpKPTXjJ20L8EV7fUap56g19N0zo0+g9aEm+1sy5EA
         k+7mtt3eVqdX5zJFPrJDed9uVTgSoCF1FwfyFlx6+/Yu5s0NXSQv34ohcCsGlPF+3SJo
         iMBDIr8/fSYHyJOEFKR+yBOUfj5HEZ0NCo0jjtwEKpy6elzrO3VJn3b58TNbKaOhfhIx
         CNhTsUk4b2QM4E3b5QnQBVKZLOqm3FcvQRUEEPos/4syYRO12P9nsIR17Hanpcs2JTC2
         IY0g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797123786; x=1797728586;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HkfLnPxcSVkk8koBgQLft/YZH9vb/uYMBiK1P1uu7BU=;
        b=oxLzRtP8cTB0TEthyqYQssqrQnC2rJSj6nU7MSL90tckTItqv5i0tU6sWPSPyn86cc
         6jaXaUSMyEjljqkY8JVUsVgz66+ryGHzLzoG06zH5pfQD2oy5yepYzaV4v+Ek+Cx6/bh
         73Hlb8YBURuZUsDXQGjqgM8hJy6Aiasxun+tzjz5JLpZFEwh8ARKHx0g/MYxYfpDZrTR
         JHiZTVBrqbNTqCgxbEP1cqqWp1JCqANapTgF0akbxXE1602jPZWAZ9aekJ0tb78eTRv3
         rkHuio7tzx1EEsa0VlVMnigqdIacurh29LrYMSwVlOxPAk3cFByoWa1wlFlj4gBPUiKz
         asIQ==
X-Forwarded-Encrypted: i=1; AL+hErHhUSbSieLFqzcfn3yb7cQREyYFHuoROLNnpq0XV1KKNpKDEJ/BU9laZAVUkRiVo8viLNAfk9UR@lists.ozlabs.org
X-Gm-Message-State: AB4q+uH1q7yGPlSi6QkRQo8VHFFBbcuAgBnJ7IpcT/8vhng3E1iZ9wZe
	w+zwihFxhCjN60c62QiSJteOKbK9CZyeRNlT/NGZtZthWBov+WwKvkNz+HuXf8SfRj8=
X-Gm-Gg: AZFdTZem5eL5wodbNnje5G/U+iiD/gGikLsBFSEh99L/IUeKO9Ckjj4O4t70SemDRdC
	RX+FT8ToNcax1/PdP77SjLjf1VHcoD/k31QS54/GSs0lVzYsjBxe1WA7lIUsP3axRKi3GwfQUSr
	OgK8+PM0on7YhSIQl0noSDPcPz+ROfzWkMrerqdUa2u/cXr5LwU1ORyDHkinkysloYHcsMlBTJc
	mFoF2Rr7+HnUkQXVdq+tqO9O8K6Ayf76KDr9alF53yJbD3rgH8RbYA4TJZOaEihZ5/Z4EVC9RLo
	lscKmOoLdObgUAPwFNknNebs2ENAIRL4AeHpAuex1sXYsMqzWu/MLlrokUJsuag4KKeKZ4shIYB
	JM9FT/ONG4qUObAFxltAOjb/sEh4wdYhBbzLZkFN8aDrXmJ6ql1Eu4z6t2kUmW17QafhoNechjV
	PrWRv2nmLeYHd/Oggls5CcQxrg+IySz7NO/akTBXRUMHPbWw3T3vZr5RpFeISIFEHyDESZwQ9TR
	yHCLCKiiBLCCX4ytHZjd9QS49r8GggMt9pBK26YSuekJ2aUUvAsJ6g0fbsHN1IFohhMWpz4/Lmw
	KrM8yRbIIRBbfDpT8yGNp+a49mGE3wMHpc2sgYOpPaQYr72FJ+MgouqyENqSLqzTkPanie9oHA5
	e4TqUyM3MFgBJ5w==
X-Received: by 2002:a17:903:285:b0:2ef:cf88:25e1 with SMTP id d9443c01a7336-2f49f38b217mr20128505ad.5.1797123786359;
        Sat, 12 Dec 2026 17:03:06 -0800 (PST)
Received: from wak.c.googlers.com.com (115.163.82.34.bc.googleusercontent.com. [34.82.163.115])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f4b3079f63sm9830005ad.12.2026.12.12.17.03.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 17:03:05 -0800 (PST)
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
Subject: [PATCH v2 0/5] ipmi: kcs_bmc: Fix probe, remove, and unbind handling
Date: Sun, 13 Dec 2026 01:02:59 +0000
Message-ID: <cover.1796936388.git.william@wkennington.com>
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

Patch 3 fixes the Aspeed probe ordering, adds the missing unwind when
kcs_bmc_add_device() fails, and keeps the OBE polling timer from being
re-armed after teardown.

Patch 4 makes the NPCM driver quiesce the whole channel (KCSnCTL, KCSnIE,
KCSnIC, KCSnST, and a pending KCSnDI byte) before requesting the IRQ and
on teardown.

Patch 5 fixes a use-after-free in kcs_bmc_cdev_ipmi. remove_device()
frees the client state right after misc_deregister(), which does not
wait for open file descriptors, so a process holding /dev/ipmi-kcsN open
across an unbind keeps operating on freed memory. The state is now
refcounted, and file operations return -ENODEV once the device is gone.

Changes in v2:
- Patch 2: move the unwind out of the loop to an error label after the
  success return, and add the missing newline to the error message.
- Patch 3: drop the explicit devm_free_irq() from the teardown helper
  and let devres free the IRQ. Check obe.remove under obe.lock before
  arming the OBE timer in aspeed_kcs_irq_mask_update(), so a caller that
  arrives after teardown cannot restart it. Reword the commit message,
  which made the IRQ free read like a leak fix.
- Patch 4: drop both explicit devm_free_irq() calls (Corey). Say in the
  KCSnIC comment why SMIPOL is written as 1 instead of preserved.
- Patch 5: mask the device's IBF and OBE events under priv->lock before
  clearing priv->active in release() and remove_device(). In v1 a host
  byte that arrived between dropping priv->lock and
  kcs_bmc_disable_device() left the level-triggered IBF interrupt
  enabled while the event handler no longer read IDR. With the host
  writing the data port continuously and close()/unbind running on the
  CPU that takes the interrupt, the kernel reported "nobody cared" and
  disabled the shared IRQ line.
- Patch 5: rate-limit the oversized read message (Corey), note in
  open() that misc_mtx serializes it against misc_deregister(), and
  reword the dev_mutex comment.
- Patch 1 is unchanged.
- v1: https://lore.kernel.org/r/cover.1796754196.git.william@wkennington.com

Testing: v2 was booted on an arm32 NPCM730G BMC on v7.4-rc6 (base
36727e33dc6a), where KCS channel 1 shares its IRQ with npcm7xx-lpc-bpc:
- Host IPMI traffic over /dev/ipmi-kcs1 works before and after
  unbind/rebind.
- Sysfs unbind clears KCS1CTL IBFIE/OBEIE and KCS1IE, leaves KCS1IC at
  SMIPOL with inactive outputs, puts KCS1ST in ERROR_STATE with SMS_ATN
  cleared, and detaches the shared IRQ handler while npcm7xx-lpc-bpc
  stays registered. A host request while unbound times out with no BMC
  interrupts.
- With the host writing the data port in a loop and the BMC side pinned
  to the CPU that takes the interrupt, 5000 open/close cycles and 50
  open/unbind/close/bind cycles complete with the IRQ line still
  enabled, and host IPMI works afterwards.
- kcs_bmc_cdev_ipmi with the host powered off: -EBUSY on second open,
  -EINTR on a signal-interrupted read(), ioctls, unbind while the device
  is open (blocked read() wakes with -ENODEV, blocked poll() wakes with
  POLLHUP|POLLERR, later read/write/ioctl return -ENODEV, close() and
  rebind work), and 20 concurrent close()/unbind + rebind cycles.
- With a test-only hook that fails the first or the second client
  add_device() call (kcs_bmc_cdev_ipmi and kcs_bmc_serio built in),
  binding the device fails with -ENOMEM, the client that was already
  added is removed again, no chardev or IRQ handler is left behind, the
  KCS registers match their state after an unbind, and the device is no
  longer on kcs_bmc_devices. 50 failed binds in a row report nothing
  with CONFIG_DEBUG_LIST=y, and a normal bind works afterwards.

The v1 failure that the patch 5 change fixes was reproduced on a 5.15
backport of v1 on NPCM730G (arm32) and NPCM845 (arm64) boards. A 5.15
backport of v2 passes the same tests on both.

Patch 3 (kcs_bmc_aspeed) is build-tested only, so testing on Aspeed
hardware would be appreciated.

The lpc_kcs devicetree region problem mentioned in v1 (KCS3IE one byte
past the syscon regmap range on NPCM7xx) was posted separately:
https://lore.kernel.org/r/20261213005230.3679794-1-william@wkennington.com

William A. Kennington III (5):
  ipmi: kcs_bmc: Initialize device state before requesting shared IRQ
  ipmi: kcs_bmc: Roll back registration on kcs_bmc_add_device() failure
  ipmi: kcs_bmc_aspeed: Mask IRQs before request and unwind probe
    failure
  ipmi: kcs_bmc_npcm7xx: Quiesce hardware fully on probe and remove
  ipmi: kcs_bmc_cdev_ipmi: Refcount state across open files on remove

 drivers/char/ipmi/kcs_bmc.c           |  31 +++--
 drivers/char/ipmi/kcs_bmc_aspeed.c    |  49 ++++---
 drivers/char/ipmi/kcs_bmc_cdev_ipmi.c | 180 ++++++++++++++++++++++----
 drivers/char/ipmi/kcs_bmc_device.h    |   1 +
 drivers/char/ipmi/kcs_bmc_npcm7xx.c   |  70 ++++++++--
 5 files changed, 267 insertions(+), 64 deletions(-)


base-commit: 36727e33dc6a7655d52370afb22696a0b418d70c
-- 
2.56.1.987.g2ec0ab4260-goog


