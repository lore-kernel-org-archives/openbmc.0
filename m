Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0DD85606A31D
	for <openbmc@archiver.kernel.org>; Mon, 14 Dec 2026 01:00:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=codeconstruct.com.au header.i=@codeconstruct.com.au header.a=rsa-sha256 header.s=2022a header.b=m9+ZGEvb
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jnhgj3KDWz3bkg;
	Mon, 14 Dec 2026 12:00:49 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=203.29.241.158
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797210049;
	cv=none; b=l4aZbJncB6g8oV3x3+isSW9yOcQZP9qUrPYur53cVHXjv703WgHC1DgtYJYNemktl7XnFUxj+0QBx7HVzon7RytRkJOHbacsdbThASUYqITFRloiz6pj+LEPLRkKluZT16qRD1pAjkKi/aSmkAE+0HiJn6Uze9gOWIu5gSSwaAIRtTUqrBqlhu51H6VWovicMooMjGdeRmesOSg6KrBuEzGhHknt7PAv7yg858Qb4cjghLAHrH8YhoFmodDsPjiNGF6i5cngAe+GqzjwzkCJzdO//OCrFwWP4IAZujfpz5/lDdMZfRZ9q18XD6WYJKRGjmXU+QeXzK69Zil95ZIqeg==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797210049; c=relaxed/relaxed;
	bh=w0zt6466PWMH1xOUKlGKVQDj5dyvdScw8mOlcZ+VHW0=;
	h=Message-ID:Subject:From:To:Date:Content-Type:MIME-Version; b=mCcqjvArt/lDYTVYUrW4PdAoXmnVOQyyTYRy6XmURu7GEk+amtJGBKQgblhR+sE4aMmG01fRdHFRsmdfpbXlWD3UFLpD8TSidWPjX0NN+VHtaV6xC1DUHajtG1CZ2/QwoL2d3a7A5nXwtuGd5dfi4tWRSk26j40GmTnd087qjdAdJt7LsNef6fQBWcgbRd/a2yspbVdGXwC/L8EIq/K/AJbNIlp4mWJ8F9Kx/tKixebxUOyRYO8QimzfjIBLe1uKUbyaRPQZM11XAD7cxgSJF58qOyiA8mGCuZFlNMMp9P+9s8Iw1/tG3/Zy984Is5OXhK5HLM8KFlnoa8RZQpUtXw==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=codeconstruct.com.au; dkim=pass (2048-bit key; unprotected) header.d=codeconstruct.com.au header.i=@codeconstruct.com.au header.a=rsa-sha256 header.s=2022a header.b=m9+ZGEvb; dkim-atps=neutral; spf=pass (client-ip=203.29.241.158; helo=codeconstruct.com.au; envelope-from=andrew@codeconstruct.com.au; receiver=lists.ozlabs.org) smtp.mailfrom=codeconstruct.com.au
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=codeconstruct.com.au
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=codeconstruct.com.au header.i=@codeconstruct.com.au header.a=rsa-sha256 header.s=2022a header.b=m9+ZGEvb;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=codeconstruct.com.au (client-ip=203.29.241.158; helo=codeconstruct.com.au; envelope-from=andrew@codeconstruct.com.au; receiver=lists.ozlabs.org)
Received: from codeconstruct.com.au (pi.codeconstruct.com.au [203.29.241.158])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jnhgh3KG4z2yHD
	for <openbmc@lists.ozlabs.org>; Mon, 14 Dec 2026 12:00:48 +1100 (AEDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=codeconstruct.com.au; s=2022a; t=1797210046;
	bh=w0zt6466PWMH1xOUKlGKVQDj5dyvdScw8mOlcZ+VHW0=;
	h=Subject:From:To:Date;
	b=m9+ZGEvbpxTtpLz0J/kaFW4T/OgnKvMYdN9iO46RV8vo3LurHqwi+4okEFT+q9z+m
	 s83eL8lTpv4znVp6ImvXrLmxr5ftdDwcQ61GnMyWSeT44c4Sw/2Tqs72NeOWVATxBW
	 470qQAhMjv8b4BX+AEUMuspiWVyE7bH1ln2DAZa5K/BZxyRMCHD1bD9zYwyqcz6y7H
	 KDm/ufGCgTHtkRpKGxFActfFv6/iN19StUC4gWz0cXiw0CmvoE2TDSk1XN7xhPn+NX
	 Us7TnWvcq4TiCitdiJeCoA2K5ISJM+m5ifdc4m86TcJhSKkocnQ59zBD7VZ9UfmROU
	 Dqec733x6btrw==
Received: from [192.168.68.117] (unknown [180.150.112.139])
	by mail.codeconstruct.com.au (Postfix) with ESMTPSA id D2D1660058
	for <openbmc@lists.ozlabs.org>; Mon, 14 Dec 2026 09:00:45 +0800 (AWST)
Message-ID: <9716bfd6c819b2fbd2efc48c912361ec363f6f5b.camel@codeconstruct.com.au>
Subject: TOF elections for 2026H2
From: Andrew Jeffery <andrew@codeconstruct.com.au>
To: openbmc <openbmc@lists.ozlabs.org>
Date: Mon, 14 Dec 2026 11:30:44 +1030
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.56.2-0+deb13u1 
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
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello,

I'm announcing the beginning of proceedings for a delayed TOF election
for 2026H2. Deliberations on the lapsed election can be found in the
following TOF issue:

https://github.com/openbmc/technical-oversight-forum/issues/69

Members elected under this arrangement will sit for a shortened term to
minimise future deviation from documented election processes.

The roll-call for 2026H2 is available at:
  =20
https://github.com/openbmc/tof-election/tree/main/2026H2/rollcall.json

Three seats are up for election. Currently those are held by:

- Andrew Geissler
- Ed Tanous
-=C2=A0Manojkiran Eda

All 3 are eligible for re-nomination / re-election.

Nominations for those 3 seats may be sent to the mailing list by
replying to this email. Only those eligible to vote may nominate or be
nominated.

Nominations are due by Thursday Dec 31, 2026. The election, if
required, will be held for an extended voting period from Friday Jan 1
2027 through to Friday Jan 29 2027 inclusive. Details will follow as
required.

As usual, disagreements with the rollcall results can be raised to the
TOF.

Andrew

