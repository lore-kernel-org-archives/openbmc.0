Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67315606A322
	for <openbmc@archiver.kernel.org>; Fri,  4 Dec 2026 23:14:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=wkennington-com.20260707.gappssmtp.com header.i=@wkennington-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=hKM0+IYa
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jh6kl1gqFz2yMl;
	Sat, 05 Dec 2026 10:14:07 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::533"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796426046;
	cv=none; b=KAwrKvPQS4HWHQrc996UFXsfPKEwLEt/+1eQ6PXzQeERow60t4qGeL8YnlAwmOgV+xDDXxw+Tlq/d5Cunxouk/mpEA0EMLfjIpfoRDzWSypODfN26yCNFrIKZbRByou5Zwan7uSDXKKVOZVdwDODstm9rf1a9irDl55OBNxG8brAEVMz76h8XrK2oWb7cX6iTnsZnlDbR/v2iFJS2Tx+S4/YRZjOpz2MQMDiTr/shSWjSNpm7mcur0XndiZ4FnS4/BL8LS3le14NKeIhmbhUTEpSSQP5+r91b6Q/MQ3TGsKG561KkaFs23qAa0f3YvQuBSWaelJ1vQ+RM3yQKNC8+Q==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796426046; c=relaxed/relaxed;
	bh=wfgyGuVQpHXcE47L95b8LHmUgJ/zewdwiF+HexXSNDY=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=ef8mxDHy9KxfQ0jaE3iMRoVh6JlFAWYSuZBmUMVRo1zP6zbh6W6z70olzZ+4ozXnAa9Q17ccCYUjKjNom3I8nxrZOqYPuXhkY0jHBTZalT/XPLObO5+IFuDwEVmWGqylj/Y8FMFyUyw3WwJrYbnH/qtW7NgnOtWkJ+ttT95euTVeBs+MvJIgnyAek4/481UECt0BlvqyqVAVr+3u0JtbHs8bSCG2xjLBhkks0CceylTNbshFXUYhGAboAxan6of0ItazApKANKHGokMqkSZvjKC0oSPP81zo1lJK1/A3xek+CzTyf2lqtq2vdmcnqX7KoZFnlQK5nRnHOqam+rVdvA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=none (p=none dis=none) header.from=wkennington.com; dkim=pass (2048-bit key; unprotected) header.d=wkennington-com.20260707.gappssmtp.com header.i=@wkennington-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=hKM0+IYa; dkim-atps=neutral; spf=none (client-ip=2607:f8b0:4864:20::533; helo=mail-pg1-x533.google.com; envelope-from=william@wkennington.com; receiver=lists.ozlabs.org) smtp.mailfrom=wkennington.com
Authentication-Results: lists.ozlabs.org; dmarc=none (p=none dis=none) header.from=wkennington.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=wkennington-com.20260707.gappssmtp.com header.i=@wkennington-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=hKM0+IYa;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=none (no SPF record) smtp.mailfrom=wkennington.com (client-ip=2607:f8b0:4864:20::533; helo=mail-pg1-x533.google.com; envelope-from=william@wkennington.com; receiver=lists.ozlabs.org)
Received: from mail-pg1-x533.google.com (mail-pg1-x533.google.com [IPv6:2607:f8b0:4864:20::533])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jh6kh6YBdz2yHD
	for <openbmc@lists.ozlabs.org>; Sat, 05 Dec 2026 10:14:03 +1100 (AEDT)
Received: by mail-pg1-x533.google.com with SMTP id 41be03b00d2f7-cdac6d19ddaso675289a12.2
        for <openbmc@lists.ozlabs.org>; Fri, 04 Dec 2026 15:14:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=wkennington-com.20260707.gappssmtp.com; s=20260707; t=1796426041; x=1797030841; darn=lists.ozlabs.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wfgyGuVQpHXcE47L95b8LHmUgJ/zewdwiF+HexXSNDY=;
        b=hKM0+IYa0Y42gJzxGmDGbV/qMQKCfK6nrRIcH1JWeApCquXsG4MNTXfNo4ilueo1WK
         B8oFYyjH9ybL0WAFKigfBpGtXSDP5HV0wp5sIoP9JxNs4wfMQ/0EaTFBp4302kKy52Re
         UgqTY5ybPvNR2UzCospd0qdNzvJOho3O/ZcuMqwIEsxG+W6rhLEHIK0kv5iLLnz2Lwy3
         SU4GNG+fafFNH3//TX5JFUAMCvvf/qEUEZVTFIRUcs7EWB/0iEUvWmuIua7jlXfQ5Kqk
         JBHrmkR/YF3258hkdg5i3NNrToHm85iuvdgenr56j7oEOW9wREUsoZB73ap8j7Wg3nSA
         r1ww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796426041; x=1797030841;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=wfgyGuVQpHXcE47L95b8LHmUgJ/zewdwiF+HexXSNDY=;
        b=q9zDkA04opseF+PooLHmOi+wFPTZ0xwE3noyZPtXrq1POK6NAAk0xcm+I8GWHwy/Y+
         OJplT8xJDBvRVg9191/UjiHUag9+M/oCf8ffzrqPo9Fbt//MLOIfZ+gqH8EcWk7JvALm
         9iJcJB4IQvOaRnHuLInPKTMZAlUJsOVhnpppaesfJioz/WE+ys2wo0x/NFcAWZGQbRx+
         qIByIZkInM0unJ1sunOD1uMRDQ+riHA2jjsWWNgIMnisaEba+kf1M9649vvewjor0S0p
         xlmuIWvJoDntRAXE+QveJSv6LMrdP9SEaSII1XBGqkBxBG/8b63fvAYsGABBwryZR+2h
         KkwQ==
X-Forwarded-Encrypted: i=1; AL+hErHvbGYYpV8ROTFjA/CdHB7l/wS05H8939rVCphLPnoFiqJRbMfgD8NT96ZMejs9tT6LlTDILTzy@lists.ozlabs.org
X-Gm-Message-State: AB4q+uHdWlykCNR9SzJODjJFHbbE+ayF+Z7Hq3SvpDCif1CsfKX6l4Bj
	s1LayCWGrGKQPffPEtCnU2VK78K+SmPEc8B0Kd469ju+CEknZIwLihEZ1ggZUpAp+eg=
X-Gm-Gg: AZFdTZcvnFdNyyS1GTebD1AD/5rS6yeOqnJluEV4rfdrK50j7dCaYpdg4nwReE/gqGs
	/YsTbJjmYSuFfV7LB2IcBX7jQHfRdS5bfpG2333tpYYFiWgTBqTUwCTSYyFGH/oxwX1x8yZqFIt
	A3BHDV9C8jzDkle8B3B+WvNyaksOXQEHTNxA3EDolf4BE0albUQCsTnSuAYXfQ7Wwptcoe8GrMH
	+t0kcmVjoVWqF5sOOBTog1zqfEgzvmW3xsd4pfTuPO+i9ZF84wGa7skC/NeJJVLSZmrxwPSHzoM
	veoHwIHL1hh7Kl1KrUKFWrbsFO8GV/GxqLPh1/d/fafUKcKfrxEfxI6rz/NEvT2q2NsO37eKe2h
	h7pzTDeTZsv0orJJ9NfuvYmq9JMSveg6zp3M8tV9F8ISKC9woIcKx++GgwOeH9QdRtugzKhrUFF
	EBufikNV2vfIdI8mHmFHPzpEHpCttgCwVsClZ/CATJJk07Bsbqe2LjDIH+V3qo9wyY0VMawTFNS
	Iave/k0ezCYCa9pbpl5YeEjBkZvylCkNrG/GPH15yb9noZtpnPcRrGhuC14+k2QJ/uyBPYepO/o
	W6rdoW8Tt+dfg3JQ4sEuhOpZc6T4tYepBYDf2nZIc6NUpZovIvwfL2IHtVnhUQJCgCSOQ2JEQtR
	8m0BqL8o+Zy7o+w==
X-Received: by 2002:a17:90b:5488:b0:3b1:64d3:f308 with SMTP id 98e67ed59e1d1-3b5e0626213mr3313446a91.43.1796426041271;
        Fri, 04 Dec 2026 15:14:01 -0800 (PST)
Received: from wak.c.googlers.com.com (246.21.127.34.bc.googleusercontent.com. [34.127.21.246])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5ddc35aecsm5872158a91.9.2026.12.04.15.14.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 15:14:00 -0800 (PST)
From: "William A. Kennington III" <william@wkennington.com>
To: Tomer Maimon <tmaimon77@gmail.com>
Cc: Andrew Jeffery <andrew@codeconstruct.com.au>,
	Avi Fishman <avifishman70@gmail.com>,
	Tali Perry <tali.perry1@gmail.com>,
	Russell King <linux@armlinux.org.uk>,
	Patrick Venture <venture@google.com>,
	Nancy Yuen <yuenn@google.com>,
	Benjamin Fair <benjaminfair@google.com>,
	openbmc@lists.ozlabs.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3] ARM: npcm: Add CPU hotplug callbacks for kexec support
Date: Fri,  4 Dec 2026 23:13:58 +0000
Message-ID: <20261204231358.3790643-1-william@wkennington.com>
In-Reply-To: <CAP6Zq1hd+6c+Nvn6jO25G+oarp=b0PFApcJi+fT3iLzWUVTiUg@mail.gmail.com>
References: <20261128095254.358131-1-william@wkennington.com> <CAP6Zq1hd+6c+Nvn6jO25G+oarp=b0PFApcJi+fT3iLzWUVTiUg@mail.gmail.com>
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
X-Spam-Status: No, score=-4.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 03, 2026 at 08:17:31PM +0200, Tomer Maimon wrote:
> Hi William,
>
> Sorry for the late reply, and thanks for updating the patch.
> What workflow are you looking to enable with kexec on NPCM7xx? It
> would help to understand where a normal reboot isn't sufficient.

The primary use case is kdump. Even for crash dumps, kexec -p goes
through machine_kexec_prepare(), which fails with -EINVAL on SMP ARM
platforms that do not implement CPU hotplug callbacks. A normal reboot
loses the crashed kernel's memory state instead of letting a crash
kernel boot and save a vmcore.

We don't need regular kexec over a normal reboot in production; kdump is
the real motivation. Rather than resending the old v2 WFI stub (which
leaves CPU1 stuck in kernel text and breaks CPU hotplug and full kexec),
it turned out to be straightforward to hand CPU1 back to the boot ROM
and make full kexec and CPU hotplug work properly.

> Have you tested repeated CPU1 offline/online cycles and a kexec into a
> second kernel that successfully brings CPU1 online?

Yes, I tested this v3 patch on an NPCM730 board running Linux 7.3.6:

- CPU1 offline/online: 20 cycles before kexec and 50 cycles after kexec,
  with 0 failures. On each offline, SCRPAD transitioned to the boot ROM
  parking address (0xffff0218) and CPU1 came back online cleanly. (An
  earlier revision of the ROM-parking path also passed 200 cycles under
  load.)
- SMP kexec: loaded the same 7.3.6 kernel with live /sys/firmware/fdt
  and initrd via kexec -l and ran kexec -e. The second kernel booted
  cleanly with both CPUs online ("smp: Brought up 1 node, 2 CPUs") and
  then passed the 50 post-kexec CPU1 hotplug cycles.
- kdump: loaded a crash kernel with kexec -p, triggered a panic via
  sysrq, and captured a vmcore cleanly.

Thanks,
William

