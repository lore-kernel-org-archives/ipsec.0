Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797470001;
	b=FDLwM5K9gaBRoNBNryvjh0UB+LA/JtwBfmN+ygY8+IjIH8sxbNgUJnAVKmbPwd9C1iMt
	 mfJeJhk/l8NXQomNQMhvF9fd6X9pu3dkpch+iaf+G/sjasQ/W5C3km8NZpjnjKVqcGiAU
	 rXrM6vHPKbD28bRTDsxU7UaBQ+iYoIumnmlOjV9j5QBsMjVpqOJwYvqKkLCGJY8zVSclA
	 yxaoOee4jHv80o05U16cnuvP27MWgM/SCMK2h1MZf2e/Ugme3MYeMNVcolgrOqrqs7gkb
	 GeB5NAOVzr8r6YZMogqEMnRetDcJzKT8Qneh1wyYgU94cR7xdOHGGF7LZxP1pdweQIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797470001;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=wKRBfceJFnA0yBIc578D/QepQHC8jPVZSgpPvNRyCF0=;
	b=W6ZrKvzJBRGI2kQi2NvB2/AypyHruDWskA1+xk+AaQPHiwNz1LB4HvQ+Tn/BpXKCw9Xd
	 BHvcGatbcwIz6jy4qkqADPGgkzcvzRw6F5Bdd59puYCLT9cmdQKk1DuC9BNmGuuuZTrT7
	 isIuUuF3mP13Hyrly8gGFt2E0M0vdnEEsqN4IAsyYSrt+TW+QUXy5OgYXihb/3+x42dYy
	 1iOTdOj/jgn93a9Nt762jOEawWwM4et7btPYqAnVu+OnQDv6hLdjdzzRSm4XG2wpvEieZ
	 B2R117DEkugrWwiOpGQ4BkGp8WVKMifxkwZpRHZrBeMI6g9F2NJr0U+pigZMF4JOA+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=f1XzeyiZ;
	arc=none smtp.remote-ip=209.85.216.48
Received: from mail-pj1-f48.google.com (mail-pj1-f48.google.com [209.85.216.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3257606A31D
	for <ipsec@lists.linux.dev>; Thu, 17 Dec 2026 01:13:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C3257606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=f1XzeyiZ
Received: by mail-pj1-f48.google.com with SMTP id 98e67ed59e1d1-3b8b77ce866so3354a91.0
        for <ipsec@lists.linux.dev>; Wed, 16 Dec 2026 17:13:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797470000; x=1798074800; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=wKRBfceJFnA0yBIc578D/QepQHC8jPVZSgpPvNRyCF0=;
        b=f1XzeyiZTyP09sBjW7L8nMKmu63Qvh74rQ3hu0P7SuexI4JgkwP5dWuf1hxB63M1bw
         xfZYr3qbe9oXnqhuImVOWAD2witugvratoErT1DiAc0fm/PNkGXT1I4Q9EJtr0RZier0
         JO11fPhZsRZ5Herlya5yDz0RICuc9aufUGdSJl0RI/PrQBKwjGLa7Pzf4HMSCmYN2JfY
         awAwjsjyk2ssOo+oyxc37I84iEgwZNmBxWbgLH+qrbE6nsZhlyE1Wd9gNVAfvS5A+nvq
         Dh9u750qxIvBUtSF41nUQw/EcQCs0IuaYaojfwwinG9mPPjfP5RQoruoPMAjY/wQUvOC
         D5ug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797470000; x=1798074800;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wKRBfceJFnA0yBIc578D/QepQHC8jPVZSgpPvNRyCF0=;
        b=xn6hymc7R0Yo8vOqAZad5NMLVQNCv2vFzhUXz22aLvtu0+qCEr//7NbA+oi4XBb+5t
         fG6rrAlaxPK41248/mADxpJes/GN3tmCXZ3iriIltbrK9Sha2B3FviWa6N039ob7Ep+N
         M8Llt9iSXsxC8jRlij/HO2/fJyHv2yKrjw1CE0w4cD0byU4yDVef0nLa05NwNwcSqRpY
         zECF16eBfTS39deRDCRlXhlakwQbNnct2d3IgFG4iTBlDG+x1zi7z0iClcgsh116Iwqs
         bTdzW6aLJsBKyQgSDBjjEVE8nZob3IhR6A7UBmzFFF0fBmJt+P6CHRxdlAp/fYVqwm2j
         B2qw==
X-Forwarded-Encrypted: i=1; AL+hErHmXYoYCsBDjqt7qE6Hqv7W99kZ2qH8ksFntbSIJvCA8+H9ZBPd91XG5JEVPrJKMNn715lHGg==@lists.linux.dev
X-Gm-Message-State: AB4q+uFyaF2crgSzoB0NtjbbvsSnHRw+3TRa9EMQMkk//ry+FE6L1vNv
	k6W5VL7VU/VyGDiY31YlRCBW9p4nKkEI1Cto/CszUdQiX6ErHtL1rzQi
X-Gm-Gg: AZFdTZeM3JOSWYdlKNvqr+/5UwRDnzEL+qBzmh2gsV5XuwRgst+L9jBoAvJyFBkOey7
	ES4RKVVp7V2Kytbm3AGrtmVhkEJ5uQmKNd70GZc75P6061KqFGjknvmSNNXI5unTqnlWDm4UuSp
	xfRd2xP2TKrTrPDwaTD/hVETUwQUaKmj9CidMr5cmupzm6cJ0z+710TOG6I39JAEd/wqrUyOfXP
	n8TOuOoC4BZ9shMEhtI1Ao/Rn1hMAMVyPLcQ0aFMetWZi41d0ThibJdg+jAxIp3/oYUUx0dTsjF
	kZ64ADbz5QTyZwD7pBqJK9HBYJGRBkU7U7nP8LDwYYBnRgXWhudkOp78SOs5hViBIapovu+ZMMJ
	UjLLaLUtpCEe/tYcXmedEtzB5Rlo+ixwpQhKxBqreO8b/tNf+y1nX3nZqV1nLjqRiXCli9tPvBd
	tfenMN1PBPbKfOZnBL44ED35mgiaDSbETiBwpgWmEx5wVtpT1o4FQxNHrz1eVhP33+SMgA7vvId
	J6QjTu/RKvSGgnMmN3ML5cej2Vmyevll819xVht9VWsiAghiKwV2DIAHkW5lY5/E8s9c7bXWdg4
	jD6bNPj8xddnlf/bbOBvwIPDW4Zu8sHYlqQZyIE8dLLEXXUNrR5jpe0ojAoO4B2OzHWGs4UaU3w
	/vOn5InTUm6K9Fy4oKeliIjhpRx6MKIiWNrB0S+rjgoTrsxdlTF9Pas1Pjg==
X-Received: by 2002:a17:90b:3904:b0:3b9:576f:17e9 with SMTP id 98e67ed59e1d1-3b97002737bmr95698a91.6.1797469999979;
        Wed, 16 Dec 2026 17:13:19 -0800 (PST)
Received: from localhost.localdomain ([114.205.61.184])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b94aefd74asm4096215a91.4.2026.12.16.17.13.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 17:13:19 -0800 (PST)
From: Sanghyun Park <z2ad0nam@gmail.com>
To: Steffen Klassert <steffen.klassert@secunet.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>
Cc: netdev@vger.kernel.org,
	ipsec@lists.linux.dev,
	Miika Komu <miika@iki.fi>,
	Kazunori Miyazawa <miyazawa@linux-ipv6.org>,
	Diego Beltrami <Diego.Beltrami@hiit.fi>
Subject: [PATCH ipsec] xfrm: refuse a transport state that does not match the packet family
Date: Thu, 17 Dec 2026 10:13:04 +0900
Message-ID: <20261217011304.102904-1-z2ad0nam@gmail.com>
X-Mailer: git-send-email 2.52.0.windows.1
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

xfrm_bundle_create() keeps track of the address family the packet has
after each state of the bundle: a tunnel or BEET state changes it to the
family of the state. A transport mode state keeps the outer header of
the packet, so it can only be applied to a packet of its own family, but
nothing in the bundle code checks that.

validate_tmpl() refuses a template that does not change the family when
it follows one that did, but it only sees the templates passed in
through xfrm_user. Other policies can still produce such a bundle, for
example an IPv4 transport state behind a tunnel state that turned the
packet into IPv6. parse_ipsecrequest() gives every PF_KEY template that
is not a tunnel the family of the policy. xfrm_policy_migrate() can move
a tunnel template to the other family without looking at the templates
that follow it. And xfrm_tmpl_resolve() resolves a sub policy and the
main policy for the same flow each on its own, so both can be valid
while the bundle they make together is not.

The IPv4 transport and AH output code then parse the IPv6 header as an
IPv4 header, and ah_output() copies the IPv4 options with a length
derived from the IPv6 traffic class.

Refuse such a state in xfrm_bundle_create(), which sees the final bundle
whichever way it was built, with the -EAFNOSUPPORT the function already
returns when a state has no inner mode for the packet's family.

The problem was found, and this change and its tests were prepared, with
the help of an AI coding assistant (Claude). I triggered it on
unmodified x86_64 kernels in QEMU, through each of the three cases
above, with a reproducer that I can share privately. With this patch
sendmsg() fails with EAFNOSUPPORT in all three cases instead.

I also ran the net/xfrm_policy.sh and net/ipsec selftests, which give
the same results with and without the patch, and checked that a nested
IPv4 bundle of an ESP tunnel state and an AH transport state still
passes traffic. I could not get a valid nested bundle with a family
change (for example an IPv6 AH transport state behind an IPv4-in-IPv6
ESP tunnel) to pass traffic even without the patch, so that case is not
tested.

Fixes: 76b3f055f389 ("[IPSEC]: Add encapsulation family.")
Cc: stable@vger.kernel.org
Signed-off-by: Sanghyun Park <z2ad0nam@gmail.com>
---
 net/xfrm/xfrm_policy.c | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/net/xfrm/xfrm_policy.c b/net/xfrm/xfrm_policy.c
index d2e938d4d..de7c05109 100644
--- a/net/xfrm/xfrm_policy.c
+++ b/net/xfrm/xfrm_policy.c
@@ -2720,6 +2720,16 @@ static struct dst_entry *xfrm_bundle_create(struct xfrm_policy *policy,
 		} else
 			inner_mode = &xfrm[i]->inner_mode;
 
+		/* A state that does not add an outer header can only be
+		 * applied to a packet of its own family.
+		 */
+		if (!(xfrm[i]->outer_mode.flags & XFRM_MODE_FLAG_TUNNEL) &&
+		    xfrm[i]->props.family != family) {
+			err = -EAFNOSUPPORT;
+			dst_release(dst);
+			goto put_states;
+		}
+
 		xdst->route = dst;
 		dst_copy_metrics(dst1, dst);
 
-- 
2.47.3

