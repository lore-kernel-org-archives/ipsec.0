Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797737711;
	b=jAfP6jJ/YXJZsID9E+MpbQF0qmRxiODjWvzdfDLgWswTq7zGs3VZkdsVbizgiX6tEObk
	 fD4phw4Jb2VCbouOu9MUNqpO9RgN490nWyxTeWHePRipTQcCy5H9+N7PIeddD9gHD1T7M
	 ltMa6vwKjNyb++N1Z7twMY5Z9j0elFBzq0w9Q8wG4Z4ZLn7W8vfJ+ymn5j5PMnSmYM+ZE
	 7pVXmv7smAP7Q2GIFPV64p7zfAW0PMre/nsYTr7AUQ84cKOH21/Stl6i+aQIrPUF5Wjxb
	 bR8iOjcop6FfwngNE6ZnN2MMf8mRW1dvJSRy2LI1ig5jaLj/WMUw1XxrZFkxm6ASSIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797737711;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=5+6wLoEqX4/PPn5yDsjwOYQpdENNzhGstsdEBzMJS0U=;
	b=Wybun8UtsFLJyqWnvSlUyj7jYJ3Id5dWi9OTwMQI/KmbvRARMZZR5jpBupiUCAZIF1ls
	 WyjhuZ8usaNLZCT5FxACmqOhP2DIO/G7fRd+oUPt1sf3L6heu/plhTYrB71Es9t4BeJJj
	 A4a1FfCpm4ltYeQr7GXWAsFhaBGyK6AcTFEFIDQoKU03nquikifFrBSy+UK8LIt4TNaa0
	 ag6667SXM7TR5nNLy7e3WsPb8WOgUmyS59GJW7LzDe7Mh2Z6rvHwYxVhMWpHJCcC75h6J
	 lgUuBU287cYxavq51b5gSim/h3iLOyy+2cm2QUl8GV3i1J0cek9U3p5IxOBRkXxEbtA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dgOVSopr;
	arc=none smtp.remote-ip=209.85.128.181
Received: from mail-yw1-f181.google.com (mail-yw1-f181.google.com [209.85.128.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3445606A31A
	for <ipsec@lists.linux.dev>; Sun, 20 Dec 2026 03:35:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E3445606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dgOVSopr
Received: by mail-yw1-f181.google.com with SMTP id 00721157ae682-8b8ed09eaa3so4105667b3.0
        for <ipsec@lists.linux.dev>; Sat, 19 Dec 2026 19:35:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797737710; x=1798342510; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5+6wLoEqX4/PPn5yDsjwOYQpdENNzhGstsdEBzMJS0U=;
        b=dgOVSoprMMjT5EHtwvpm0ZnIl7psWnQ85V9aq8SDhsEKs76mD2WH+lkdipGYcKCPFm
         6O0SBvuCVpcfQjm/OrEumZHCCe9s5WK01z/GVWWIIPwWdHD3rUamH75bYVBg3ODoE1Sj
         AFSOarbYvrcmPGkV/Y+400E9YlyaE29/FKowwAlFVyIIuSUxvJ7tf8GvOCBF1Q71U0Yy
         q9xc96Iw6lZ93xgywpv30T611In50uinx75OX1JP5hbZrbjd1hVEiI0Rmig5v44EzHqK
         cQc5mBzpKP2F14691B2j6Exqwh5YNucGEebw2FYHEPSuiAfVA6xQViZWGucpdrH0tmj/
         tlOA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797737710; x=1798342510;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=5+6wLoEqX4/PPn5yDsjwOYQpdENNzhGstsdEBzMJS0U=;
        b=AbSC/bopwf+C6aZo1cFNHrTdvjnSTMpf2pPumB5QFKfhRlqT+RLf79MvvsdWwMk4lL
         zNcIml86R6mXRYB0kBWbqz0gd0N5V/y6Pf3XDsBlkeu4RfuJCk/Y/sP2ztVrzb+xBr6/
         OlPYZehtIesWbYaovhRj2P2/+D5yIjPDlq9xYol29h/R0ZSkTB2s2YP35/1dGzWfF63X
         5urdC72TPH0bDYDtrz/jgEJbGqeDUCc6piDO0oYRHMqBc8iAYxpQqq1gxs3DjVBIwQb4
         NAOXArEdfR7cknZVPKi5/ITIts6+6n/SsfmQP5uSnEg4FE/RuimyU59JrItVdBKIuozb
         1tXA==
X-Forwarded-Encrypted: i=1; AL+hErExC83D857/zW1fmx4c5c19poClONqUEBRO09i9ygkKI879trr3UgSbAw051R+RB3j/2LkF1g==@lists.linux.dev
X-Gm-Message-State: AB4q+uEHOdevADtWAdJPNAIYoQHSnartFmRD/oekxGMQViMfHUontmql
	QN9twA/cXLqc7esz/FizxGieKY+TKYVZE0nKDUqKcyipWxEpvPWNr2Hm
X-Gm-Gg: AZFdTZcR5nruvDBlHeKP78Ae+LIyARuyA+WC6L399cW/p5ktKYwU0rEfsTIZYMyJlBQ
	XLXMu4kiJ9hCNHk+karAxEB7lzWNDgVEDu8gr9aXxTQavcnv3Gw6EjCm4jEEyD9klyG4qftLEUs
	4DSnefQegflvFyllo8286n9WQOTmVr4JzbRUuTloECtLjGaQNMtogjCHlyoJgqdSHxPLmc7quBp
	40jflhG9vgKgtyriOAvWAT7U+qoQPVPVg/gFvz1PUdkRwoAobI/Ua80J7G+y0MAJGhzeMOkoODg
	EwgP7I4SjviaZDIp22PBc7m1Ih4y8otsNpsBAOySH94mcyJvl1TMzjRRyVfxVtsKOvZ7UM5QxFX
	lwjdB4XP5kgnN4+SK3hIl4zMHQQWKV+vTOCSjydXxip72QpjHQEimlODbhLRUzq/u9aNyvxA5YE
	nbOQHoYBe8c9BuGauBV1K05L758a2vNM0to2d5NMKfJ1gtShomIZuNNH9wQs/AGdgpynSpDPEHj
	v0zjlKT5uFIKA5w+BoV5Q0CFj5Vz6O/Sd0CUz+QSGCXh94o/ND2aQhALFZeWmjJiR7dBgGObPjC
	Eiq0EH7KtW/Pry5/mcPTN9sKeSPsNyEJYQ3ehp0cvHQsKQ5GJq7uL6YHNs6a5yF5R+41HtI/U9k
	=
X-Received: by 2002:a05:690c:693:b0:8b4:ed65:1f43 with SMTP id 00721157ae682-8b8e4e94b91mr11488127b3.66.1797737709819;
        Sat, 19 Dec 2026 19:35:09 -0800 (PST)
Received: from VPN-158-226.vpn.usf.edu ([2607:fe50:0:f802::4046])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b8e2d3fd34sm15822077b3.2.2026.12.19.19.35.05
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 19 Dec 2026 19:35:09 -0800 (PST)
From: Juan Agustin Niccolini <juanagusnicco@gmail.com>
To: Steffen Klassert <steffen.klassert@secunet.com>
Cc: Herbert Xu <herbert@gondor.apana.org.au>,
	"David S . Miller" <davem@davemloft.net>,
	netdev@vger.kernel.org,
	ipsec@lists.linux.dev,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Christian Hopps <chopps@labn.net>,
	Antony Antony <antony.antony@secunet.com>,
	Sabrina Dubroca <sd@queasysnail.net>,
	Shaomin Chen <eeesssooo020@gmail.com>,
	Roshan Kumar <roshaen09@gmail.com>
Subject: Re: [PATCH ipsec 1/4] xfrm: iptfs: free held packets on SA delete to fix a netns UAF
Date: Sat, 19 Dec 2026 22:35:01 -0500
Message-ID: <20261220033501.66140-1-juanagusnicco@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <axkwEUulzQSXwg94@gauss4>
References: <20261201032200.37030-1-juanagusnicco@gmail.com> <20261201032200.37030-2-juanagusnicco@gmail.com> <axkwEUulzQSXwg94@gauss4>
X-Mailing-List: ipsec@lists.linux.dev
List-Id: <ipsec.lists.linux.dev>
List-Post: <mailto:ipsec@lists.linux.dev>
List-Help: <mailto:ipsec+help@lists.linux.dev>
List-Subscribe: <mailto:ipsec+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:ipsec+unsubscribe@lists.linux.dev>
List-Owner: <mailto:ipsec+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Hi Steffen, sorry for the delay. Here is my LLM review of your
LLM review:

On Wed, Dec 09, 2026 at 11:40:17AM +0100, Steffen Klassert wrote:
> Can checking xtfs->dead after __input_process_payload() leave
> xtfs->drop_timer armed or leak an overwritten xtfs->ra_newskb?

The timer can stay armed, but it has nothing to do when it fires.

Both stores to ra_newskb, in iptfs_reassem_cont() and at "Start
reassembly", are made under drop_lock, and each is followed in the
same iptfs_input_ordered() call by the dead check under the same lock.
So once the SA is deleted, either iptfs_delete_state() or that check
frees the packet. When the re-armed timer fires, ra_newskb is NULL and
w_savedlen is 0, and iptfs_drop_timer() touches only xtfs. xtfs stays
until iptfs_destroy_state(), which calls hrtimer_cancel().

> In addition, because iptfs_input_ordered() runs without xtfs->drop_lock
> (and iptfs_input() bypasses the xtfs->dead check when reorder_win_size is
> 0), two CPUs executing __input_process_payload() concurrently on partial
> inner packets can both assign xtfs->ra_newskb = skb before reaching the
> xtfs->dead check.  The second store overwrites the first skb pointer, so
> iptfs_reassem_abort() only frees the last skb and leaks the overwritten
> skb along with its secpath reference to the SA.

This leak is pre-existing, and this patch does not make it worse.

The store at "Start reassembly" comes from 075694765446 and replaces
ra_newskb without looking at it, so the same leak happens on a live SA
whenever two CPUs run iptfs_input_ordered() for it: the drop timer
releasing saved packets while a new packet is processed, or two
receiving CPUs with no reorder window. Both stores can come before the
SA is deleted, so a dead check before the store would not catch it.

This patch does not touch that store. The new dead check frees
ra_newskb under drop_lock, after the CPU that stored it has finished
with it, just as iptfs_drop_timer() already does. The leaked skb is
never processed, so it leaks memory and pins the SA, but it is not a
use-after-free.

I can send a separate patch for it.

> Checking xtfs->dead under xtfs->drop_lock before assigning xtfs->ra_newskb
> or arming xtfs->drop_timer in __input_process_payload() and
> iptfs_reassem_cont() (and before re-arming xtfs->drop_timer in
> __reorder_drop()) would avoid both issues.

If you prefer the dead check at those places, I can do that in a v2.
