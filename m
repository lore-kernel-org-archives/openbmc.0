Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1929606A31D
	for <openbmc@archiver.kernel.org>; Thu, 10 Dec 2026 15:54:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=VMhTY48E
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jlchj1DBhz30hC;
	Fri, 11 Dec 2026 02:54:29 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2600:3c0a:e001:78e:0:1991:8:25"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796918068;
	cv=none; b=bwCgaek755Hxdo5mimIhbCf4/L3Kr9T/RRaJ2FBncJzqH2FAD6H1X8cMyalk/RU7kq2i1+6N6awdPgj0DFfoduWy2yiioGewsrKF0tqRe5TE1oFAoVErHfh9SrSn3i97fRrV4Bj5Sow007dDzoNVZ2ULbs5ZO3RjaeonrA3IESTx0jww6yp2w6gOLRJmp0rghLpPcuTWeNyD5ri0ySWp5rT7DVNlhE6R1BVBU6EiunMTQx/5IWGO4A03GMkqRBvtfoZcyivwqhB6Vwh3UjkZJB1JCqdrdMzoTidFZM4IiH1zl7Ta1GvF/f14R/bbbmkbhst2DMMDElxr3TUiL54PEA==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796918068; c=relaxed/relaxed;
	bh=xc0yRcPVBXT+KV1Fxy9J4Z60SbR7fwZiYRyhRA2V+SU=;
	h=Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To; b=i48GRWe1CR1wbMEhXv6+RcVWr1fL3WtrvkiLfKFAm4gzNNMqmPk2jLmgf6QFIQjkCW4e7fhblt3NkoNFapDo4/D7P23KECRM5B8lYNlkSk0crJGklEOVemT0/n6lgLUxFcNOAaIDcVwiFxzYjjrRU7wl+/Oppctgf7f2W/H4lWbOUZ1ImlgAy1hXniiLISOybslUXHhEY8VQqFrR9gbiwL4URSEvohIty6E5ljZStTJLGpFHkuwW9QA2tp9rbCHcphHzoAoSaLoew0BTnQ3IGwo7KA+TtC3No9H0Aw1sdh3wBSAlM1xVVej8cT+i34SRlfEINbBJb7ZsAqFA5NAPmw==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=linuxfoundation.org; dkim=pass (1024-bit key; unprotected) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=VMhTY48E; dkim-atps=neutral; spf=pass (client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org; envelope-from=gregkh@linuxfoundation.org; receiver=lists.ozlabs.org) smtp.mailfrom=linuxfoundation.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=linuxfoundation.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (1024-bit key; unprotected) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=VMhTY48E;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=linuxfoundation.org (client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org; envelope-from=gregkh@linuxfoundation.org; receiver=lists.ozlabs.org)
Received: from sea.source.kernel.org (sea.source.kernel.org [IPv6:2600:3c0a:e001:78e:0:1991:8:25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jlchh0Fqlz30Wh
	for <openbmc@lists.ozlabs.org>; Fri, 11 Dec 2026 02:54:27 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id E6F9940686;
	Thu, 10 Dec 2026 15:54:24 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 48C1E1F0092B;
	Thu, 10 Dec 2026 15:54:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796918064;
	bh=xc0yRcPVBXT+KV1Fxy9J4Z60SbR7fwZiYRyhRA2V+SU=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=VMhTY48EkyenfyiM+FRoYxnzsWawdlAbc1Mzmra4yNEKLCngesMVdlRs1lM+NEDgt
	 w9KL1slzRi7Ppv4I/sSISkmKv9VS+QjkjVy4Tlx/Z0y+5iXAQgrXeWHYcum9ikxCzE
	 K9EXNxDyW+BLYlO4/YxfqOW0wxNUA2U2MO9vpzdw=
Date: Thu, 10 Dec 2026 14:50:43 +0100
From: "gregkh@linuxfoundation.org" <gregkh@linuxfoundation.org>
To: "Winiarska, Iwona" <iwona.winiarska@intel.com>
Cc: "openbmc@lists.ozlabs.org" <openbmc@lists.ozlabs.org>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>
Subject: Re: [GIT PULL] PECI changes for v7.5-rc1
Message-ID: <2026121036-ocean-collision-6634@gregkh>
References: <0a8aa8c84e0694d668242c06414782e989fa1056.camel@intel.com>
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
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <0a8aa8c84e0694d668242c06414782e989fa1056.camel@intel.com>
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PULL_REQUEST,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_PASS,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Nov 27, 2026 at 09:10:46PM +0000, Winiarska, Iwona wrote:
> Hi Greg!
> 
> Please pull PECI update for Linux v7.5.
> 
> Thanks
> -Iwona
> 
> The following changes since commit b6a9fa34ce4187cb69d3c588a4bbffc31ce5db8f:
> 
>   Linux 7.4-rc4 (2026-11-22 14:57:40 -0800)
> 
> are available in the Git repository at:
> 
>   git://git.kernel.org/pub/scm/linux/kernel/git/iwi/linux.git tags/peci-next-7.5-rc1

Pulled and pushed out, thanks.

greg k-h

