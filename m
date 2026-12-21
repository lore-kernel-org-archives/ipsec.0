Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=121.127.44.66
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797867060;
	b=YWBWgPfe7t2DOVQ/85jOC+nytEGAWb2n6h8p21tdkwfLutxeJeW6S4JSehuyHb2n8zsj
	 zfdBeGs61SbhSHGOPx1tzwbp9qKY6ZSs1lKowBqDjy22wzhm+L6b3ZUNpOZqt44GkxSPg
	 D56RnWTgceyb/aYVENpyLfBqBtXW+bXcUUXrQji/D1gYvNZrFfz3SKcLzjC+DOdfNVorS
	 kZVTed4wsJI0W/gaIVvdv1lStMier84ZVC7U3JImvY8YfaRumXXDqF2vzAjwKLzEW1+Dh
	 j6YTzPMnFfuXCe4kCkSaIdo1TNPG/QtHGJIEG/ZhNCPwIcO7k7bMxC4ISrw13gXgiXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797867060;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:CFBL-Feedback-ID:
	 CFBL-Address:X-Forward-Email-ID:X-Forward-Email-Sender:
	 X-Forward-Email-Version:X-Forward-Email-Website:X-Complaints-To:
	 X-Report-Abuse:X-Report-Abuse-To:From:To:Cc:Subject:Date:X-Mailer:
	 Message-ID:In-Reply-To:References:MIME-Version:Content-Type:
	 X-MS-Reactions;
	bh=XFs9jHBr1Pmysl6FyaWGKhGCPtvex65DfV9/NkC4mVs=;
	b=hwrneYkMWW99ZIavxFZwon5Wu62mxZ5icZ7HtIruMn7t28tRKxskjNEZoHVDcYGh3QF3
	 yuQNyXvH43lmn3Sy9nkWmiQ0KFKoR/8djUb+iycm44iGMTYY15w6sqnKKhzpnC/aTpkCB
	 YayJtEsAo3coOeDSfvjk20ZydWxatj/tMCZDWcBeYYDYxG/s9/qmzzJNzQeRAzN/TksDJ
	 1J6CP54qXRMWbsKQIzQUOvy85KcRp+S7CQgwf7/cTd3GZOHhyv4cEtdVhiBX/l/GOCcaA
	 lFrA81Xk+Kmda3AjqrYXTAWqa3Xg9Mg1VQPcCd/Ycwfg/GbBgC96L3/uIA9YZoKGB4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ovn.org;
	spf=pass smtp.mailfrom=fe-bounces.ovn.org;
	dkim=pass header.d=ovn.org header.i=@ovn.org header.a=rsa-sha256 header.s=fe-13eddc7e57 header.b=j42MBxGv;
	dkim=pass header.d=forwardemail.net header.i=@forwardemail.net header.a=rsa-sha256 header.s=default header.b=dKmTAv5u;
	arc=none smtp.remote-ip=121.127.44.66
Received: from smtp.forwardemail.net (smtp.forwardemail.net [121.127.44.66])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C959606A31A
	for <ipsec@lists.linux.dev>; Mon, 21 Dec 2026 15:30:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1C959606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ovn.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fe-bounces.ovn.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=ovn.org header.i=@ovn.org header.a=rsa-sha256 header.s=fe-13eddc7e57 header.b=j42MBxGv;
	dkim=pass (1024-bit key, unprotected) header.d=forwardemail.net header.i=@forwardemail.net header.a=rsa-sha256 header.s=default header.b=dKmTAv5u
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ovn.org;
 h=Content-Type: MIME-Version: References: In-Reply-To: Message-ID: Date:
 Subject: Cc: To: From: CFBL-Address: CFBL-Feedback-ID; q=dns/txt;
 s=fe-13eddc7e57; t=1797867048;
 bh=XFs9jHBr1Pmysl6FyaWGKhGCPtvex65DfV9/NkC4mVs=;
 b=j42MBxGvidw79UYUNgLOAnVGCTeZPmwchLQqbAf8/ibtQOZz1kmFlhTMcqDYboARL4j7hYJ4w
 xEBYFbHjGrW0lAgYADF0ELcl7qZ98R1t3BYGaKlywrnXESF87tB3ZL0xT0jBIbb2yrXd/peU7cF
 wBktCqc4hZQDoajToRF0lw0=
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=forwardemail.net;
 h=Content-Type: MIME-Version: References: In-Reply-To: Message-ID: Date:
 Subject: Cc: To: From: CFBL-Address: CFBL-Feedback-ID; q=dns/txt;
 s=default; t=1797867048; bh=XFs9jHBr1Pmysl6FyaWGKhGCPtvex65DfV9/NkC4mVs=;
 b=dKmTAv5uqbYCVBsWsauefJGgeZxMWhxJZydnL7Jk9eXsph9z5/fvo1kIA0MbnSOmvHcap2c4C
 6yZotuqmFVkGgbfY8n+Y6iD3QsowdkjCFpAP24hoIKQVO03t4sEmDbzk3rw18J6FfM6kip+YQWb
 Yr9R+bE9quE5VlkT7aomgaA=
CFBL-Feedback-ID: 6b294625a53590ce18b3a423:645f4da9a5b7b264310c3ef2f1406419
CFBL-Address: abuse@forwardemail.net; report=arf
X-Forward-Email-ID: 6b294625a53590ce18b3a423
X-Forward-Email-Sender: rfc822; echaudron@ovn.org, smtp.forwardemail.net,
 121.127.44.66
X-Forward-Email-Version: 2.19.56
X-Forward-Email-Website: https://forwardemail.net
X-Complaints-To: abuse@forwardemail.net
X-Report-Abuse: abuse@forwardemail.net
X-Report-Abuse-To: abuse@forwardemail.net
From: Eelco Chaudron <echaudron@ovn.org>
To: Paolo Abeni <pabeni@redhat.com>, Enno Richter <enno@nerdworks.de>
Cc: netdev@vger.kernel.org, ipsec@lists.linux.dev,
 Jakub Kicinski <kuba@kernel.org>, Eric Dumazet <edumazet@kernel.org>,
 "David S . Miller" <davem@davemloft.net>,
 Andrew Lunn <andrew+netdev@lunn.ch>,
 Steffen Klassert <steffen.klassert@secunet.com>,
 Herbert Xu <herbert@gondor.apana.org.au>, Simon Horman <horms@kernel.org>,
 David Ahern <dsahern@kernel.org>, Ido Schimmel <idosch@nvidia.com>,
 Willem de Bruijn <willemb@google.com>, Kuniyuki Iwashima <kuniyu@google.com>,
 Antony Antony <antony.antony@secunet.com>,
 Mark Gray <mark.d.gray@redhat.com>, Qiuyu Xiao <qiuyu.xiao.qyx@gmail.com>,
 Beniamino Galvani <b.galvani@gmail.com>,
 "John W . Linville" <linville@tuxdriver.com>
Subject: Re: [PATCH net v2 2/2] geneve: avoid emitting outer source port equal
 to destination port
Date: Mon, 21 Dec 2026 16:30:40 +0100
X-Mailer: MailMate (3.0r7038)
Message-ID: <1C5185A3-AC87-4CB8-A6D2-9B49F1AFE9D1@ovn.org>
In-Reply-To: <59156bb8-4337-4f69-ba93-321216016da6@redhat.com>
References: <20261220053559.16002-1-enno@nerdworks.de>
 <20261220053559.16002-3-enno@nerdworks.de>
 <70e8cd42-966d-4a7b-b280-b53b6d6f7f5c@redhat.com>
 <20261221134157.14895-1-enno@nerdworks.de>
 <59156bb8-4337-4f69-ba93-321216016da6@redhat.com>
X-Mailing-List: ipsec@lists.linux.dev
List-Id: <ipsec.lists.linux.dev>
List-Post: <mailto:ipsec@lists.linux.dev>
List-Help: <mailto:ipsec+help@lists.linux.dev>
List-Subscribe: <mailto:ipsec+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:ipsec+unsubscribe@lists.linux.dev>
List-Owner: <mailto:ipsec+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain
X-MS-Reactions: disallow

On 21 Dec 2026, at 15:21, Paolo Abeni wrote:

> On 12/21/26 14:41, Enno Richter wrote:

[...]

>> Avoiding sport == tp_dst in drivers/net/geneve.c makes the default safe
>> for all callers (OVS, Cilium, iproute2, ynl) and backports cleanly to
>> older stable kernels without needing UAPI or userspace changes.
> I'm unsure that patch 2/2 is a good trade off: enforcing a given
> behavior to deal with a specific configuration does not sounds good.
> I think we should avoid hard-coding policies into the kernel.

[...]

> At very least the above needs explicit documentation, but I really
> suggest pursuing the explicit port-range configuration.

Hi Enno,

I agree with Paolo that excluding a specific source port in the kernel
is not the right approach. This should be fixed in userspace, in this
case OVS.

OVS can set IFLA_GENEVE_PORT_RANGE when it creates the Geneve device,
for example using the same range the OVS userspace datapath already
uses by default (32768-61000). This should still give enough entropy.
Older kernels would need commit e1f95b1992b8 ("geneve: Allow users to
specify source port range") backported, as Paolo mentioned.

Would you be willing to send a patch for this to ovs-dev? Setting the
range in dpif_netlink_rtnl_create(), and checking it in the matching
verify function, would probably be a good starting point. I'm happy
to review it there, and we can discuss the configuration details as
part of that review.

//Eelco
