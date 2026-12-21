Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 388A3606A31A
	for <openbmc@archiver.kernel.org>; Mon, 21 Dec 2026 08:00:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=1/W+LrXp
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jt9fV3GSKz2xnS;
	Mon, 21 Dec 2026 19:00:18 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::42c"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797840018;
	cv=none; b=jsWTWxTstpZk/38y9iRTd2StqorfLhvCHCSJ71IInRkvJs9Dlpoo+N2GX+u0GfhFGJkTUNVWbS+cfbyxnkOOcRNPN34iW6gSxOYbwggSmHpxpB8+G2534Cnp1PByoMcbk1avBcGfhxfGNegWGfgm3XUCU5MtuSYnBmPHDF3t0AuFPjiRRkw0apLdveB3W4vknwJGk5PU1beQui5Bcy7rtMfWNIhszx0sUKIjbqOhz50lU+uwEJCRZnSqlwl0oXS/+C9i9yNtRg/gg55waxShGPujWu6lSqP8Qr9qnFofLRixKcpk2TrsMyI+DAXWmJh1vOjJtbSepdjL7DOeTzT/Yw==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797840018; c=relaxed/relaxed;
	bh=szqypDKzURMxQQKxa83aPz17CMDXda7RT1Yq3+iT1V8=;
	h=From:To:Cc:Subject:Date:Message-ID:MIME-Version; b=RFVc+v0Lc9BWkL0D0odUy7wSyD//20Q06SNNlqvePeGgvgKnid6S7YM8eL0I72kL4w9gOUIHr3BpziX3FRePD+0chd0KUVoOZh16WzSBJTa6qajxGWTrx9+unag6BjN7Rq9VMYOMIaEEDi9VSqDQhetmY547vh5+zh5gsXM9ipVGxjm/a4obips6lJPU5DvZMDZrYmxOBuBt6tMDDBwQHfqYO7S0Uc/FpexfNve0ad8eTv1Wf5LXNwcXZp3pVg1s4p4UFyu6icZpA0uQdISKO0hDWrzeL7/9coBk4yyypfN7IlPYUMDsmSZ2kQwFmpVvevnZXIgH+ih6TzO3hYIa5A==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=wkennington.com; dkim=pass (2048-bit key; unprotected) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=1/W+LrXp; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::42c; helo=mail-pf1-x42c.google.com; envelope-from=william@wkennington.com; receiver=lists.ozlabs.org) smtp.mailfrom=wkennington.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=wkennington.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=1/W+LrXp;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=wkennington.com (client-ip=2607:f8b0:4864:20::42c; helo=mail-pf1-x42c.google.com; envelope-from=william@wkennington.com; receiver=lists.ozlabs.org)
Received: from mail-pf1-x42c.google.com (mail-pf1-x42c.google.com [IPv6:2607:f8b0:4864:20::42c])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jt9fS4wfRz2xLf
	for <openbmc@lists.ozlabs.org>; Mon, 21 Dec 2026 19:00:15 +1100 (AEDT)
Received: by mail-pf1-x42c.google.com with SMTP id d2e1a72fcca58-8e9cec84da4so2787044b3a.3
        for <openbmc@lists.ozlabs.org>; Mon, 21 Dec 2026 00:00:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=wkennington.com; s=google; t=1797840013; x=1798444813; darn=lists.ozlabs.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=szqypDKzURMxQQKxa83aPz17CMDXda7RT1Yq3+iT1V8=;
        b=1/W+LrXpcOuB5UQW73GSd6ZTiEV+hKZ2DBRbr3fZRdaV+OksMtnwqiifDhabvzm8zy
         VyznHfbomuY+CyEajFx/Z6Cg3zbGiD0C0Qav2GHAMBHVA4OuIAiTCF2gMO9xgLxRogeF
         B5I0xqGStgQa8RwEBVIFlpnIuhan2hNkjHFRostrI+gAjDTJcpBmfO48MI5W9N8cSXMq
         11N0TqyFkEVwbBmySNKkkbQudTo8epyUuln8MKdvx3UEwdkdXWCV7VjW5xf+7WfHWtSm
         OO9kSsdxjj7dqVxerkkoRhUMucVpyQ29k5CEHpFHBLqAEmxVRleiIDkRK+0Y2jDaeSFl
         QHmQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797840013; x=1798444813;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=szqypDKzURMxQQKxa83aPz17CMDXda7RT1Yq3+iT1V8=;
        b=qnevKZdLQslJSOUCO8jtC6GY1pMle6ZDUbxoQlYm4e9Lsh1LwsJUrWEagPhZexWfdo
         HJAuNXV2TrvUhVE8niG7Ucn6a10JhmIYUT3k9DGxEguDhCmjV4ocjJjTStGiCsTz3rK6
         3DUAGUIi5x1RBMoN3yiofhacIqqpx6ZthO4gxD7FWdN5JDlMafWv2Q4orbq7Vicj6aTZ
         ENiQKiECLFBceN70kjm8RyGp5x/NWX65/IJ4qz7CpIXHJpnASG2RN6b7UzcnfoMfmoBg
         mA7XDMfeIanm2V1Q9onfRAnYQazrY0HTT3HWr9WFW9KIQrZ//vEmSqauOWZokyize65Q
         /qzw==
X-Forwarded-Encrypted: i=1; AL+hErGg0rIMyoENxm+n3chLITUMtwvzrVOdBH4XUcL2QdgM7UM5Sl2mFGCNWzR779fWP87vNTx/ECbJ@lists.ozlabs.org
X-Gm-Message-State: AB4q+uHB04h/2fwy13POXtubTtMmKsG0RkYie0Es75WZcbZ2N2PET1ux
	9gyRTgSOSL4S77qpZjie36ojv79ihmnVQUB2n/hinzkZuv14SMtM4ynqaWDRc0SRSWU=
X-Gm-Gg: AZFdTZdxwIlPU0FkOgPQLpnGNDdMtDtJbD7DJDKi8A713VJKSkyBxghVoTBjKieHC9y
	7sHd+iO7yS8OqvrVpssYw2lm8kASUax5bBVuTdgYARV0jIsMILS/r1Pqoh8jOWMQCSODDPr1j2M
	srngp2FoLqYEFJ/UvtGchdjqOhCkUfRWGeg2/FoWJQ4ebI5enVsiAyz1PcwFVez30thyvvL/qMO
	Uz0QgxLF1fMtrTeV4cUkIAErjqv3YFjGWz8u4SfGT+6s1uRhfaPLu9sS4P8+4fAjeQRtw9GSwNf
	BzfiFt+Zb70uOXkuZfRMzvi5K/ocyxy1YKhit07hJpE3iLv1TNVOsQh69uJvgwnF6Ezk726UukK
	cRdsQsUZpLurHgJXIZE/E4dOBMyXdAtlNRuTlgl4ov0vlshqYDLHXSiGlLdxnJvukGlMZ5cYivk
	6Bb3b9ZpUCYO4zYzs8KfrQwNkn6y6Qmb3U4ugshHTSfJgfpvYhPHOaaYuIWYu3MjNaoGeh/N4qH
	22GLuHnprCUDbZhLftSEbUNURCmXp/NLa0CXZt0vtv8aqZX7zrIvP+6H34xjFibOh4y6ms6CCqi
	WtiMvJgsMTkclgR1O8wYcu/AvJynVoslsW4zYxaoMgNQfPtCGyk4x2Ej6evdLisPZR6sBzBL/mx
	Vqz9/Igdpi2/TdgHNRy+RKvOh1SpMPEn6OoQ=
X-Received: by 2002:a17:90b:388c:b0:3b9:c589:ff22 with SMTP id 98e67ed59e1d1-3b9c58a1279mr4211924a91.31.1797840011754;
        Mon, 21 Dec 2026 00:00:11 -0800 (PST)
Received: from wak.c.googlers.com.com (115.163.82.34.bc.googleusercontent.com. [34.82.163.115])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f2462529c6sm4802088b3a.24.2026.12.21.00.00.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 00:00:11 -0800 (PST)
From: "William A. Kennington III" <william@wkennington.com>
To: Stanley Chu <yschu@nuvoton.com>,
	Jim Liu <JJLIU0@nuvoton.com>
Cc: "William A. Kennington III" <william@wkennington.com>,
	Tomer Maimon <tmaimon77@gmail.com>,
	u-boot@lists.denx.de,
	openbmc@lists.ozlabs.org
Subject: Plans to upstream NPCM8xx patches from Nuvoton-Israel/u-boot?
Date: Mon, 21 Dec 2026 08:00:09 +0000
Message-ID: <20261221080009.3505412-1-william@wkennington.com>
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

Hi Stanley, Jim, and Tomer,

We are moving our NPCM7xx and NPCM8xx platforms to upstream U-Boot main
and trying to keep our downstream patch set as small as possible.

Do you have plans to upstream these three commits from
Nuvoton-Israel/u-boot (npcm-v2026.07), or would you like help sending
them upstream with your original authorship and Signed-off-by preserved?

- c2a1af8d9adf ("arch: arm: npcm8xx: Add A3 chip ID")
- 3e3eed89232d ("net: designware: Soft reset SGMII PHY on NPCM845")
- c22d01568b0b ("net: designware: Assert GMAC reset on NPCM845")

Separately, we carry a small NPCM8xx board_init() workaround downstream
to disable the GFX module (setting MDLR bit 3 and skipping PIXCKSEL_GFX
setup in arbel_evb.c) on systems that do not use BMC graphics. We would
prefer configuring this via DT so a single U-Boot build works across
boards without rebuilding, though a Kconfig option would also work if
you prefer that (or is there another mechanism you already have in
mind)?

Thanks,
William

