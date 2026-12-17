Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED4C7606A323
	for <openbmc@archiver.kernel.org>; Thu, 17 Dec 2026 23:20:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=wnnjaPHM
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jr6Fk3T4dz30VQ;
	Fri, 18 Dec 2026 10:20:10 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::42c"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797549610;
	cv=none; b=BSMmdj476qG1cypNQdvPL93xv/Yt+zUlBBPkmOLLw6ex2dLICEc8huNQbqO61Clf0bA4NtWmJfhz936+L6pOQKxR+5v9LceHSESsh39oX1lU+5Fu9OD29l8VMz3P2G0yJmzUJq1SgW4H3qz2rgf5zgct0ibfOf+PgDIt9+IKo9lg3lSVl59tvNwbReUi7ckBNkuqKali78qnULFwlIC05rHSXMeWmu/m6SYYTHbQW68pQslavN67lX6mV9pILSUxgIxb8SU0l9sLzk22wQoyG3YQ35PBAqWOcJY7HtHdJB5STpxNhPqu8A3VYZUnvK8Eq8oKzGRPaB0+FQ5qYCFvsQ==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797549610; c=relaxed/relaxed;
	bh=G1bwJCfLNy6u+Q3NAuKQog2E+M/vWGqQOQy5cxTlxcs=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=eMCNX+v7HqsGnckkSEWGLsrqJfFqf5e+btyypADRb5BosQoist4S1eEgUgcDVHcxA44OaPxXQXfK/awo9BoyrDHnrXaWIOeKiBBNv1KsUUjHEBiuMHpYAX30SsEO3D+k8D9Antr0gwvshnyX88hSBq9bQSvGwG2NbloHuxnVlMThwlN4pnvqLW2YnSKQ/ObVmUu2bHbbNl+mUJhrRcZCwVUW7unXHkqp6x6GmgMfQa7ns8VqeIS5jOUVahdogX3W/yQC8ZUSYTVVklgbOalWlgdecgrm22GTp/a56WDGa9fx0/9CySHtApqHJyudxXORTpdv/E6p+1Zs7CANvgiFKg==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=wkennington.com; dkim=pass (2048-bit key; unprotected) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=wnnjaPHM; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::42c; helo=mail-pf1-x42c.google.com; envelope-from=william@wkennington.com; receiver=lists.ozlabs.org) smtp.mailfrom=wkennington.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=wkennington.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=wnnjaPHM;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=wkennington.com (client-ip=2607:f8b0:4864:20::42c; helo=mail-pf1-x42c.google.com; envelope-from=william@wkennington.com; receiver=lists.ozlabs.org)
Received: from mail-pf1-x42c.google.com (mail-pf1-x42c.google.com [IPv6:2607:f8b0:4864:20::42c])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jr6Fh3HMlz30C0
	for <openbmc@lists.ozlabs.org>; Fri, 18 Dec 2026 10:20:07 +1100 (AEDT)
Received: by mail-pf1-x42c.google.com with SMTP id d2e1a72fcca58-8dfd285e3b9so620181b3a.1
        for <openbmc@lists.ozlabs.org>; Thu, 17 Dec 2026 15:20:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=wkennington.com; s=google; t=1797549605; x=1798154405; darn=lists.ozlabs.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=G1bwJCfLNy6u+Q3NAuKQog2E+M/vWGqQOQy5cxTlxcs=;
        b=wnnjaPHMLHh14CFWCi/t5jzD8bjRhuhXraPQRTxSaUJnWUw6piLoGeVbvkOKazi1hp
         J69/sLbCJHjYyjZFUtiiN4AfYCI6dpCbQngJa3n/POSawIKRJzWqXkZowm5ki86BdY3b
         aHg7l3QHgrY2p0IwS+lweY8AsZQ/tWr8oyjXgxDZQ1VRnsRTy4jrWqLP1blaxbBF7nbZ
         MOg92oxuv2gWQHRb8QTSH2WFpI02jFEmFmC3NFigp1NGCdf7hcnGqERWO6zTpoRVCUNM
         WyO4SWw9i2U7L2SY/iKIJaDkeyyHrDRYhENsjD4awRmkKCAiwqrdEyZTFbu2B5I6Hci4
         T3eA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797549605; x=1798154405;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=G1bwJCfLNy6u+Q3NAuKQog2E+M/vWGqQOQy5cxTlxcs=;
        b=v7JTWItmdDpCf/SymSAdNkgX9wkbxTO5bLvH99HrKHd3EN5n9frBbS4D2TV/JOwgki
         m3hUCb/ORn/in4tbQ2ovPTACFK4FfZCd+pjcpStRWUmmo5SiNJqwgHJm7bqYFM0a41T/
         kLZxePT9LOPpgqoV1nln1lSAMQ8edZN+Y4hjDFWGMjgKaYtUMFTrj9AhWD71vVQUecln
         aqq+vNrJ20bVNdMZbnqnz5O9xhp7anei9s8bE5cYMNqZuzwnPO5Nd4oc8iWG1AZzBjiK
         fGbU2dNcQvaiXkUOUnQ0mZX+6vOoMoaNtuBTwL+ycZMdT7kpj9/h5zaViW/UAFu3l7U6
         HX/A==
X-Forwarded-Encrypted: i=1; AL+hErG813tFoMh0gf2coGw9IFkDxOOGAYUW6FwDVv2thDX22F95NenXjp4jIzCznBoXUheqUmeoIuxm@lists.ozlabs.org
X-Gm-Message-State: AB4q+uHWkZLEDoHWw+7QTmd42jRaBl+sc7e7+K3/Tn5082kNfKQbHKMS
	yb2vTt1rfJhKZg0IbI7hJsJvK9cBTbvBJb2Y9eGCKaE194W7nFkm805SZkdCq9BOfug=
X-Gm-Gg: AZFdTZfZCYimTiBuitDwtG1R8CPE1wY2w5y3rwMQYcOMKd67dINrLusZejEfh5Ovyne
	ifTTNbFX6P40j67gn+NC48QcQ193FKD4T0h9lS6vZi59ZIfmOkOSn2fz8II5Ivuai93x+5Xf2Vl
	fi/mEH8svkt+Z7SYqOc8cyx8PJqiCnTaiglESmEDQx19tDlv1FzsigmyEUCJTAJ0SQhWIxH1d/M
	OIDAfw4UIgX18jbWg1JJVjjaNlNZeJWFkzmY8CRdIMb+I7N1Ld0EYtWfuDM//qaOu7C7a3f7g9j
	rgr01VydMEfKOHNaYurdqi6UYM3PVGLeh+J7UM16NhtOorKcddlaeyE3g+sxF+VoivEkWqyNcd3
	EaqseYL56WwTTbG/m64pFd4oBJXDg70WgznVcMXclZlil64SPLnKvkfRBt3/S9D/FROQnHGyfgl
	H8MFMKbScjFcdKwD/t8GEI8a7URSc6GLB8itZOePWTY3U6PAwj1XcbKVNHt+rcuLAHdoGuFQVtn
	BDOuXdyNbkLomjUUpMWkGWzVWLrP0oW2bJAtv66lKIBaqFbH+e9oUCDOXYkjV1QKsCUm4pcFDKB
	7zJxk8PcdkycRVHkD/jFSV2vY+dyGCzsZ3kNj3hGVKbUElmnzxsecQL8h1ov7ZouUwqxW2GSiKf
	Zl6SjoiS/zUcCDGA80xGosSf0wBQfC8RY+HzBnGIeUulBoZIaZigMS9HC
X-Received: by 2002:a05:6a00:9083:b0:8e0:89a7:201e with SMTP id d2e1a72fcca58-8f210f03326mr2854313b3a.52.1797549605177;
        Thu, 17 Dec 2026 15:20:05 -0800 (PST)
Received: from wak.c.googlers.com.com (115.163.82.34.bc.googleusercontent.com. [34.82.163.115])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef79be2f9csm9573332b3a.31.2026.12.17.15.20.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 15:20:04 -0800 (PST)
From: "William A. Kennington III" <william@wkennington.com>
To: Avi Fishman <avifishman70@gmail.com>,
	Tomer Maimon <tmaimon77@gmail.com>,
	Tali Perry <tali.perry1@gmail.com>
Cc: Andrew Jeffery <andrew@codeconstruct.com.au>,
	Joel Stanley <joel@jms.id.au>,
	Corey Minyard <corey@minyard.net>,
	Patrick Venture <venture@google.com>,
	Nancy Yuen <yuenn@google.com>,
	Benjamin Fair <benjaminfair@google.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	openbmc@lists.ozlabs.org,
	linux-arm-kernel@lists.infradead.org,
	devicetree@vger.kernel.org,
	openipmi-developer@lists.sourceforge.net,
	linux-kernel@vger.kernel.org,
	"William A. Kennington III" <william@wkennington.com>
Subject: Re: [PATCH RESEND] ARM: dts: nuvoton: npcm7xx: Extend lpc_kcs reg size to cover KCS3IE
Date: Thu, 17 Dec 2026 23:20:04 +0000
Message-ID: <20261217232004.2324746-1-william@wkennington.com>
X-Mailer: git-send-email 2.56.0.567.gdb80ae8cd5-goog
In-Reply-To: <20261213005230.3679794-1-william@wkennington.com>
References: <20261213005230.3679794-1-william@wkennington.com>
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

Hi Avi, Tomer, and Tali,

Gentle ping on this resend in case you have an NPCM7xx or NPCM8xx board
handy to review or test it (upstream npcm8xx doesn't have the lpc_kcs
node yet, though the same sizing applies downstream).

Thanks,
William

