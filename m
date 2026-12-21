Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7CCFC606A31A
	for <openbmc@archiver.kernel.org>; Tue, 22 Dec 2026 02:46:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OBJPaGzW
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jtff65XMLz3bcj;
	Tue, 22 Dec 2026 13:46:38 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::731"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797870295;
	cv=none; b=YVK/Okfq5dDaRiE9bMykVZENNj2MF1hvCOK/OSQem6Al63a/F5oonmPaFyX+w/Uu06mkKBaoW7uewtdTVsOHDns8Af8v2kgpz0+KEeGtIVTmgkViNM4kjAQ0J5x9DWEjN5sG5GAm2nBntww+o5sMwedRAk3zATP7U89nk9M0L7xCb1EH7+DlVLVmH8H0xXe/j+kcr5Htr9ErHHF8fjgxdKLfkvTC2FMXI7YPsutdaZ+2RmdKHIwR0jqtO9y94e1jfSGK6OqjtxF9fq663/HLU2Cezdx0M1VqyONLIcFT3k9+mKYLVykbrCeUU1uXR1agAXYvDnybCshDJtQmH1LaAg==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797870295; c=relaxed/relaxed;
	bh=WGAQuL3htxrM9SzoplSuecTRQP5j0aR5X95QUgRxbeU=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=lFS57cJMepqeTG7WUtBLQwoLvPVGbBBTbqbpTpmVCWbFwWEYPwHriHhwXMLBYb2F7uR0htNSC62PbsmwQ4CSx3HA87cO3ov8ceFtA4ATq9sv70XRHRWfFlzv7oTif1i81NgyJtU3TTZMTzbwYPbotvIPIjKmbIHxdf9hGM2KX2rB4xuM0x7gPb/Q4Mctykda3zLAlu0lNyP3QBbAa6dtgdmONE5rQCQdWH1W4W52eM+7DyQ3C5XzKfoSOstfTFp6pf9zbUq6Sn0Ji0VERNh6dXFbT52cVpPqRzLBTmXY5maQSz/1MfO9rMBs6uXr5Rv5Zu9cmm2ZYSdwu6A2f38uwg==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OBJPaGzW; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::731; helo=mail-qk1-x731.google.com; envelope-from=gyf161023@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OBJPaGzW;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2607:f8b0:4864:20::731; helo=mail-qk1-x731.google.com; envelope-from=gyf161023@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-qk1-x731.google.com (mail-qk1-x731.google.com [IPv6:2607:f8b0:4864:20::731])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jtNrk4cyXz3bmc
	for <openbmc@lists.ozlabs.org>; Tue, 22 Dec 2026 03:24:54 +1100 (AEDT)
Received: by mail-qk1-x731.google.com with SMTP id af79cd13be357-94c649bfee7so315385685a.0
        for <openbmc@lists.ozlabs.org>; Mon, 21 Dec 2026 08:24:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797870292; x=1798475092; darn=lists.ozlabs.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WGAQuL3htxrM9SzoplSuecTRQP5j0aR5X95QUgRxbeU=;
        b=OBJPaGzWDJyREgNNn95XcI5ZDehVkDbXPEsA4VnthXnAwFwn5Uc1rGD9HheHKaZwow
         noy4IX9MfARXJFBqYug4G4jBmuiV+QZecjhYFT652U9lNVm6+IxI83uNkX8JddODiXUr
         U/kC8IntdFL7wqQvnaELi+0sOnlqa/usU5k5qkLsbrnQ1TuvBXFDSa0ncfPzi84zHA/R
         blE75nhQRMLrcpmE1fzG2Hq+OlnKyM3K8z1MlvQl8aitFNRDIHmocmyonBxowIzKX/Xy
         jy+gMPGTL9xVAf0JLpus0gxAxVkAAk/bFn2W43orRwl8p8nVhtgn67vsuVJr5jyLWaE7
         WQ4A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797870292; x=1798475092;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=WGAQuL3htxrM9SzoplSuecTRQP5j0aR5X95QUgRxbeU=;
        b=G2j85eWfuYbf/LhDyJjl8kD0ligkb1SnFkqkOFjw3IM3iuQFTpEef+4CUUUQEchf/g
         IzVc5GiDpWMCxzUZEwzeKqrWLH0B4bP5B2E5EH6ZnefDkF6gbi4mUMbdThm/9ShbRznG
         FJH4np30jKrtRtXi89dgI9wC4vCrtt5tedmYZCFSSXNEKBjNBiJ/jH8ShsaOnjRCpBxM
         9GjwG8cBX6jlnZsE0+LNkRs5ny3KpMuSI3rnl2JtdGfOBCLcZBxGS4Uaw863xPiswhKL
         XKJx5Ao0SqMZZwM9/Gc1vafCI1q4yR19UM7r5R27hvatJ2ufvSnDj+imDFYOAbRcQ/JP
         hgVw==
X-Forwarded-Encrypted: i=1; AL+hErGPnOsLF4j80T21vYwMOxvkkJDYG0Rno+lhC5ioASDHDzQBIQOeC0QZOuntpkCntshz4+w43yxu@lists.ozlabs.org
X-Gm-Message-State: AB4q+uE76xVJQfV38M2aeWrYvH64gQBAzAnxsiSlkWQQVZfVYVgEg0m8
	KGStVNX8b0GM/X4JtuVxoNe6sVT3r4Y+otU3f5IJLD2KeFMS4Ns2Kd+4
X-Gm-Gg: AZFdTZdLBI8BITbDiQml4gFmKclzgIFlA00lafHHMt8BLzczpMTKAUJUWZWDk5avSGw
	rHmfgrcFamJCuvrvgfO+jztCN7w1qk3HX+aRkRdUWp23DLN0wpnli72gbLQL0KWHYB8ESrJGRU/
	Wm+RZ4F1Osk/9su01LWCg5fBq3S/bODJrokYKNnnE1OZehbkmEKf9iHAB2bV6rdoIoznQAGy+Rq
	aEj2kehU9CdifUCjbZocpsXS64kScJhMyLBZ1mcImc2FxqQo34gQ2ITN1KmkDtGOVrwE1p4YlcD
	FbC7HGhrWrssFZ9UmMk4hquM71QyPfJNmElFRY8m4ejheND3HqejUTt/hhvJ0FFYBAFZsSkRjkd
	cLTcLXwGnFe9EhhwEfm/xMq+2b85jKJK22cQ7d6+1PK+R8FTWY2fuhlCkzK2iBcF1YNFJ55i4dg
	OGj0Hi+/gmrb4D4mSkCyKRXnAVhdTDWWUliMVS0KJmfhFiqif0x6FeYl9Bxgwk6d2dvKJzXzB0s
	Rn0NKzeYgAw6/VVQ6OLUsfIuAq6lN3y3bX14poumZS8WEiXk7o0mDG5jdZ054UIuANnA6+H879v
	lGd23E2NsiaDmySvJBcyimNAYk5ZdrTnGwgysIyLNs68bU9/Oa93LmPi875m8FjltCOH4FqG/qg
	xS22PHJBSoRv2S/7wh9xzDFTEzuSU9w==
X-Received: by 2002:a05:620a:4004:b0:954:2a97:922d with SMTP id af79cd13be357-9542a9798admr649953585a.3.1797870291563;
        Mon, 21 Dec 2026 08:24:51 -0800 (PST)
Received: from LAPTOP-DPAKMOI4.it.purdue.edu (pal-210-106-74.itap.purdue.edu. [128.210.106.74])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951e01ce79csm590924785a.42.2026.12.21.08.24.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 08:24:51 -0800 (PST)
From: Yifei Gao <gyf161023@gmail.com>
To: Eddie James <eajames@linux.ibm.com>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Joel Stanley <joel@jms.id.au>,
	Andrew Jeffery <andrew@codeconstruct.com.au>,
	Ryan Chen <ryan_chen@aspeedtech.com>,
	Billy Tsai <billy_tsai@aspeedtech.com>
Cc: linux-media@vger.kernel.org,
	openbmc@lists.ozlabs.org,
	linux-arm-kernel@lists.infradead.org,
	linux-aspeed@lists.ozlabs.org
Subject: Re: [PATCH] media: aspeed: Serialize resolution work with the v4l2 paths
Date: Mon, 21 Dec 2026 16:24:44 +0000
Message-ID: <20261221162445.12083-1-gyf161023@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261221012052.21507-1-gyf161023@gmail.com>
References: <20261221012052.21507-1-gyf161023@gmail.com>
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
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Please do not apply this patch. I submitted it without sufficient testing.

Sorry for the noise.

