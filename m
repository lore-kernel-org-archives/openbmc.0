Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0EAD1606A337
	for <openbmc@archiver.kernel.org>; Tue,  1 Dec 2026 11:03:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VX8RtEe/
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jdygK6yPzz3cVt;
	Tue, 01 Dec 2026 22:03:41 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=172.105.4.254
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796123021;
	cv=none; b=HwXFmOo+2yWHyknFrbzFf6AfdFdh3MFtRJNIawEvQ2tmPfKWMr6aHl15Tij6+nLcF93r92a7PuyfgGeDXIbvG0U02XH7r6STfatulU1gbbBCz0FtLlHV52eusHx20EqjJW67FuAmb0Ltkw/emlOnXiExkzmxmVMtVvLmyTlksn3hrDCNLFgbpVYFgIIWuBxQzdPZawV2kNWXOwCTm1pv6kEVMxn169xl4ldVbjdutlVIPuNN71347DoUAVB0VIKRlbiK18zyLlKPUqnLKBA/GcPS4Fe08ZP5Jb8rq8egk53Yn9FggAAcs05xrZukpM3GG+v1N0RTmEf34VlB+5wMNA==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796123021; c=relaxed/relaxed;
	bh=iITTCpCmZQ4KXSSm44QulAaAd5qcIpjs1amakTEbMIc=;
	h=Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To; b=WzJvcXBvUNiqRSzTww9NySKV+jowuYanjsl62fp3zg8220jtTFZHhSxGV17EmqtgJN8uVt0KkZWrUriKMzrWhKl0RaaCyintrlUXBc7qdRRc6EmtS+8eyGKgKqgEPdkjt6Q9EuMRnh+JsOBs2ALev+kdanbWlaOU9r0Z0CFQwxccr/CCEU4XeaovJeyciYneWxh2ZbWKjat09MZesF8oz5cUfYD6ogBXqTCkQ3YzNP9h9Q7QGlaOkwQlu1vpT0T1hkp01BG7fUQn2GeahR6mfuXwR558QfIDZtErivNXNmGCIxOdfg9gvt0rDKsC2mqVzAk+dbhKZptrtumL0t/jIQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VX8RtEe/; dkim-atps=neutral; spf=pass (client-ip=172.105.4.254; helo=tor.source.kernel.org; envelope-from=lee@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VX8RtEe/;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=172.105.4.254; helo=tor.source.kernel.org; envelope-from=lee@kernel.org; receiver=lists.ozlabs.org)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jdygK0QM0z3cVK
	for <openbmc@lists.ozlabs.org>; Tue, 01 Dec 2026 22:03:40 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id F06966248F;
	Tue,  1 Dec 2026 11:03:37 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B42A81F000C1;
	Tue,  1 Dec 2026 11:03:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796123017;
	bh=iITTCpCmZQ4KXSSm44QulAaAd5qcIpjs1amakTEbMIc=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=VX8RtEe/8Hro/wjyORqWgfwcIUdOPqQhpfREnSP75Kzh/uqvc31C5tdWOkvF9IdxQ
	 wLLjb2nITRRE/ZsvcBaW2TO+BG9+hRMgcYhGj4xvQqXo/gXves0EYxEG/gocNiAeIm
	 DAVwZ2RCOROSkTjf9GN/WWRZH705QLxM9J8qGJKQIOy1aArfaAXzw8UJfddpq+YTxA
	 aMkT94H3Kc8DJB3AveKZKmtKXRRWn8HTo3PXUJSVAzvRpsi1OW1RZ01RnbQmJPYUKs
	 WEUSNoqAhObwDiH5E3Qi6RyOQ/We6X8ODY7UdZ+6Vkbgl6ruO/kE6CYGwGBSFo1tj2
	 KljeR84qdMQow==
Date: Tue, 1 Dec 2026 11:03:29 +0000
From: Lee Jones <lee@kernel.org>
To: Linus Walleij <linusw@kernel.org>
Cc: linux-kernel@vger.kernel.org,
	Andreas =?iso-8859-1?Q?F=E4rber?= <afaerber@suse.com>,
	Andrew Gaylard <ag@ffroot.co.za>,
	Andrew Jeffery <andrew@codeconstruct.com.au>,
	Andy Shevchenko <andy.shevchenko@gmail.com>,
	Avi Fishman <avifishman70@gmail.com>,
	Benjamin Fair <benjaminfair@google.com>,
	Dan Carpenter <error27@gmail.com>,
	Dvorkin Dmitry <dvorkin@tibbo.com>,
	Haojian Zhuang <haojian.zhuang@linaro.org>,
	Harshit Mogalapalli <harshit.m.mogalapalli@oracle.com>,
	Jacky Huang <ychuang3@nuvoton.com>,
	James Tai <james.tai@realtek.com>, jordan_hargrave@dell.com,
	linux-arm-kernel@lists.infradead.org, linux-gpio@vger.kernel.org,
	linux-omap@vger.kernel.org, linux-realtek-soc@lists.infradead.org,
	Maulik Shah <maulik.shah@oss.qualcomm.com>,
	Nancy Yuen <yuenn@google.com>, openbmc@lists.ozlabs.org,
	Patrick Venture <venture@google.com>,
	Shan-Chun Hung <schung@nuvoton.com>,
	Tali Perry <tali.perry1@gmail.com>,
	Tomer Maimon <tmaimon77@gmail.com>, tomer.maimon@nuvoton.com,
	Tony Lindgren <tony@atomide.com>, Tzuyi Chang <tychang@realtek.com>,
	Wells Lu <wellslutw@gmail.com>,
	Yang Yingliang <yangyingliang@huawei.com>,
	Yu-Chun Lin <eleanor.lin@realtek.com>
Subject: Re: [PATCH v3 00/12] pinctrl: Fix memory leaks, OOB writes, and
 resource handling bugs
Message-ID: <20261201110329.GJ90630@joneslee-mac.roam.internal>
References: <20261127140602.2790001-1-lee@kernel.org>
 <CAD++jL=54Gmiq_Tyh7qcMJXPWDVTDPWtDMqpXXTQQeEGtA-5yA@mail.gmail.com>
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
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <CAD++jL=54Gmiq_Tyh7qcMJXPWDVTDPWtDMqpXXTQQeEGtA-5yA@mail.gmail.com>
X-Spam-Status: No, score=-5.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, 30 Nov 2026, Linus Walleij wrote:

> Hi Lee,
> 
> no point in holding these back because Greg has said
> we must fix these and so we should, so I just applied all except one:
> 
> On Fri, Nov 27, 2026 at 3:06 PM Lee Jones <lee@kernel.org> wrote:
> 
> >   pinctrl: single: Free pinconf settings array with
> >     pinctrl_utils_free_map()
> 
> This one has a nontrivial merge conflict and needs rebasing
> on my "devel" branch or linux-next
> whatever you prefer.

Wilco.  Thank you.

-- 
Lee Jones

