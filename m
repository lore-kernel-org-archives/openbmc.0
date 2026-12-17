Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5C2B606A31D
	for <openbmc@archiver.kernel.org>; Thu, 17 Dec 2026 23:20:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=wxUntNt4
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jr6Fk0jx0z30DZ;
	Fri, 18 Dec 2026 10:20:10 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::1034"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797549609;
	cv=none; b=QclnOGtXFYiMg23pWDa9bloXk16f3rM/MHpTL1aNFUXR8C7R5/xGdBMTA5voSbNE2u+btQOoKZQ6he1w8cIBVAMLQQE++34tZ3/n4qMn2Q4iClvhg66J4KYGg+TmFUCG+6E3qz0IS7b6caOYlPrFsH1btK2MmfJ/u6lCEbUw0ChNnobUAyriUG7A1eOAzD0UWbpZr2QRey0jOToJyRH9eLYaL+10aEJBm2x540QdgZ9vXoKOOLjaOq3wD8yrhlVXmXlDG1vTKP7VCUSMirO/Fvq88+71VysKZbIL7d0dICp+YbMA8JXfgjssCzpHnPvkt4fee9qX71F8ckgRbzRlSw==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797549609; c=relaxed/relaxed;
	bh=xuUFpJDHXH2ehD80kKhpUhH5GuctBTBtWmLw1D5bmJw=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=EjZ6atWfz7R0Y98qfjM+hSmPZFcXQnoZGRohBvMJeLPhhELqlxxW/ptdE383Y0pb1roIZi1uq6fe82ZRv9yVwjn7ueopqnjdlsjZ5Ggu57aV80ELz/mrufnkJJnohBzOMbTHbTXxyJmqTczHSdgyddMvxrX1vFlxPFVS6X/CZf5vxJbsX8rzBXfkm+eB4jb+iXTp/hnD8ZkCO0VfCMvUd6FhHwga0KfrM3BeeWWTKLvaKglYOxuW4NjZkmQoMxQzMHzepBWjRVDP3CWIrqa1WPbzANIui8hpf+QQQTv7FMkNlKNBT4t5ZhedoYeSlhCf+Bo9wKxK0sw3mutSQ1lDwA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=wkennington.com; dkim=pass (2048-bit key; unprotected) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=wxUntNt4; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::1034; helo=mail-pj1-x1034.google.com; envelope-from=william@wkennington.com; receiver=lists.ozlabs.org) smtp.mailfrom=wkennington.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=wkennington.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=wxUntNt4;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=wkennington.com (client-ip=2607:f8b0:4864:20::1034; helo=mail-pj1-x1034.google.com; envelope-from=william@wkennington.com; receiver=lists.ozlabs.org)
Received: from mail-pj1-x1034.google.com (mail-pj1-x1034.google.com [IPv6:2607:f8b0:4864:20::1034])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jr6Fh3MChz30FB
	for <openbmc@lists.ozlabs.org>; Fri, 18 Dec 2026 10:20:07 +1100 (AEDT)
Received: by mail-pj1-x1034.google.com with SMTP id 98e67ed59e1d1-3b4cd193b50so645975a91.1
        for <openbmc@lists.ozlabs.org>; Thu, 17 Dec 2026 15:20:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=wkennington.com; s=google; t=1797549604; x=1798154404; darn=lists.ozlabs.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xuUFpJDHXH2ehD80kKhpUhH5GuctBTBtWmLw1D5bmJw=;
        b=wxUntNt47I8YXZFxAepYlffB5MfoWi2nP+SqL6QW9UeyUD1o2klADWHgZ3gn0P9mBk
         Z+SxEIVYKtouXgfXS8SIjNE6AJToTFFJE+t27MVrVRbXXbdZwoaYmjpa5M9CLeEFKxlE
         qQz112uvUdUyjYjs2ep5zCs8OLlenE+IvvoBeEraSxHhTkFVh3CgHmhYEF+rJEVJozpA
         rRDYue6mRa4rWm9MLOEZ820yBP4O/ciGrDiHHlgQlQM2dy7qLx6yhj8KAPxmPqSiO7k0
         nzzD7QjQy1F5qDfdudnx9WWXzv+CyVV2nLvZKc4GbpkyG7vwU3N+yFYZ4rRpvLisGdmR
         pEXA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797549604; x=1798154404;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=xuUFpJDHXH2ehD80kKhpUhH5GuctBTBtWmLw1D5bmJw=;
        b=EAH4x+fWG0bdL+bZukg9VHQdPQsXSq3Q1bg3cFuRHq48enNBF/W9ws6Ug+hOY/fIS4
         5M5PNq9ogWigGYiEZU+QrulTsBe7GCcogGzjXhKVPEKZ/myK7nv6pNvuFMYAmwEtW3f+
         6EVUzjo9hym+LsFIUATJSmm960wSYAwTVSI9Ef6aqHKJJZGJamt3f9atCgZV01FslakT
         4lZRJCdoU0eaRJsBb50EUI7zqgoEtwnQNi/sF4vxix5jEENN1g9tMluIOgY6p6ISFJZF
         r+aou0JhENOsca6yzDf7bWxIt/ojbeUbpwkx1XMXk5rBSJ+eB8XaSmClQjKNlSabtG29
         60Og==
X-Forwarded-Encrypted: i=1; AL+hErGYZIi0VtkUh4KC2m5JQQctJlpf/DVQFwQE5ll2QI9o9RQr24cOl74bVWmEjkRl6DrzyxYdLmME@lists.ozlabs.org
X-Gm-Message-State: AB4q+uHZtCxrA6eRv9NqNmszdn4yiXgg1VdtHB3aqZOQSoxdG6cCErZb
	hNO0l1yvLfGCecDsk0AbcFxZpWwVA90u9qPibekKldbBr7faU6tS1CWtD08qMujJ1fg=
X-Gm-Gg: AZFdTZdmyqO2Hz29uw091egQyezPr7cnT6WkAiNdeLfQmBQhA5TuMxjEwx9GSjLFBOA
	n1z5ezPnXM+l/rm2r8kGeB3RdMAo63xStdW6vbXXrr85YdIOK4GNtcv89eOhoP2zmsUwu5gb9Lt
	5rHZVapPiCJTBtHmFgmHFOogwwuIViir5Dxpshnj7e9ppgZO/BEWDU3zdtoPlAwNQNUdxGwO0hJ
	Ut9IHwDmqqq30jLt5KaV9nSCSJP8sDo7iQXPH6uAIYQbTv2FjazfXxysdFMgEytnw465zRbMbTs
	7ANUngX+8DDJeZbvEIyPbmWPKSp/C5uJGvIuFepNNOEcdZ/Bi+GVB0qwEGvB3C2gMp9AFFEdSTZ
	q5yyYF/vssV1dXmVAeuCQOBxT5vlkkoBuYaAQPU1lt1w36cTmivkenDIPkvL7w7PO0Ml8i/vqvO
	QcIsoX2PsNWoWXDE+DubH3X1IYYS4CjIN7kAwrO1QcHGngUqkJ5d/V+uYlFU6Qrj39ZiHGCdR10
	OhLW3TzDJrDLVMwimR3xHgNWx1NZzCEul9Z7F9J4gv0DbjSeGBd25s2gNVa/VXUBmoCF8lORTJ4
	WisU52qObU8tyo3iMhJFHi1FkJIoI+l0MCM4RH5I2QaMqEBQ9NrfEOUsHen+e7wHVLe/gObtcyN
	z+BJS/FJqS/sf51qaeZQBwc3untyfTddncEM=
X-Received: by 2002:a17:90b:2782:b0:3b1:832b:bb3d with SMTP id 98e67ed59e1d1-3b97000dc7amr2454551a91.57.1797549604136;
        Thu, 17 Dec 2026 15:20:04 -0800 (PST)
Received: from wak.c.googlers.com.com (115.163.82.34.bc.googleusercontent.com. [34.82.163.115])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef799f8337sm9662121b3a.21.2026.12.17.15.20.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 15:20:03 -0800 (PST)
From: "William A. Kennington III" <william@wkennington.com>
To: Andrew Jeffery <andrew@codeconstruct.com.au>,
	Joel Stanley <joel@jms.id.au>
Cc: Corey Minyard <corey@minyard.net>,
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
Subject: Re: [PATCH v2 0/5] ipmi: kcs_bmc: Fix probe, remove, and unbind handling
Date: Thu, 17 Dec 2026 23:20:02 +0000
Message-ID: <20261217232002.2324723-1-william@wkennington.com>
X-Mailer: git-send-email 2.56.0.567.gdb80ae8cd5-goog
In-Reply-To: <cover.1796936388.git.william@wkennington.com>
References: <cover.1796936388.git.william@wkennington.com>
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
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Andrew and Joel,

Gentle ping on v2. Corey mentioned on v1 that he wanted feedback from
users of this code (especially patch 5) before picking it up, and patch 3
(kcs_bmc_aspeed) is still build-tested only. If either of you has a BMC
handy to review or give this a spin, I'd appreciate it.

Thanks,
William

