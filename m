Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798467888;
	b=sWlRWKCLnKN2LxfQZTzPOZGPKaD4fYaREIhxyB+1e0bQjpGVxGVzilKY96ZwGzfmlOjS
	 //EQWxmLxY+UQiLjjiBQGhr7L6Sx/GpooN0Hmn9mcPo8QdRfXvC0XQ/hTjBHf2EALNTLX
	 GO7/Vn2n3gU3i9S3eD92AjRPau/Iymi5rDwn1+VfKuZphyZlkqUwz/PVz7HhiEyrY/Kle
	 6ZTGCc+jkDGGjXOsL4mE3bX0O0yqNUq5MpejEaeOX0yKbV1nHC13QvADeMTiBBlJZ/l1f
	 YPKm16v+eW9x2dCEmf5HZ5cP/6JnTuelvOL2CXSf1stG56Q8lsofxvCsAIXu3D4ev8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798467888;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=PE82j9WNZ2ohq1onLK3ZTzs4p6ywCsQMf73sVXhjZ6g=;
	b=vwY459e2njZZwZAoe6MKx5QaXL8niLmh6TWMmNSFSB5V+fbpe055Ms6SF8SlQv27OG+Z
	 jsOM6CmT+xreP4IR3W0Srub2uSdkqMUW2QhDf01kaUJPn4PLT9LMEjl7wrBy79pJNfUay
	 7d/jmoxhOJ6vhJcVV01HXwmAqIW2HP0g14GsUIP0lfUFMzzvdA+hQIh0SqbYBru0ESVC2
	 G/ippNQQ7AH27S29ElgMEENljKTIQtA6UlylMQGSKWScH3HVKThjOW+H3ZyvgjkUyC9dc
	 k/ZpZ/8C1CLDlsNcLe+XQq7Sf98EubmRF+drQTrmt9DHqnT2mn93eRU/peTf4hEF9gQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=DnCf3lrc;
	arc=none smtp.remote-ip=209.85.208.48
Received: from mail-ed1-f48.google.com (mail-ed1-f48.google.com [209.85.208.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7BF45606A682
	for <ipsec@lists.linux.dev>; Mon, 28 Dec 2026 14:24:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7BF45606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=DnCf3lrc
Received: by mail-ed1-f48.google.com with SMTP id 4fb4d7f45d1cf-6b8977f2785so6427501a12.3
        for <ipsec@lists.linux.dev>; Mon, 28 Dec 2026 06:24:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798467885; x=1799072685; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=PE82j9WNZ2ohq1onLK3ZTzs4p6ywCsQMf73sVXhjZ6g=;
        b=DnCf3lrcg3wpCqplPU1N2UFrJTKQZ1x4qkByRZ/vlPWFvdeFwPKn44VP9uGHUWnH5i
         DDE5VmNRE1lgvugSUfcCld/p5GSJNsGNf3kZKrhIAe0zSRGrv8sltPHvo5Ow7rp/LLGh
         nDZDclxYrwIT8I1eQa0rYyJoFrbLWz2C3IalgHdW4i4w0GJeQI/ZDtSsBcxtI0H8eHrK
         HnRC658FyFuu7QdSzF/zqWmfpirdbb1Wpr0KpQZGwU2L2bQYywT4rR9WgWDz8W82aAlr
         FBD3MPahhsh33ygUbuyaIzJN4ltghIXHdO0kmq2p3s7SEPp/Wn28Zr2to0tzRLvK7Ffh
         X/kA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798467885; x=1799072685;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PE82j9WNZ2ohq1onLK3ZTzs4p6ywCsQMf73sVXhjZ6g=;
        b=WAF8+fvxqe/xuZ2rvYecjdqm0VKVRtSQ9k0XCeP+uP2k2X3zNW97p30wixzS/UPe0E
         zYCu0kmToUZIs6FaNaVErJXH3HlopWPUDottH463y1ScuOu/SqtfTHYmVMTCGrsrEIk6
         d/ZQJWxXaKnXWr7hl7nquZlbzA3CgEx/SEIgu9Ox9oYXWXLZu/CXphwEDQz0aKwmBuNK
         3zZyXYI1NN7YGeF5VkRhWt+c4DOj0HTe1ca9/Shvauegx+TWlTNT1uIHmca6HF1/6qHV
         byB3o1InFZftu9UIXrWWGtWEbq2C+kIbNFzfsP3zhLA6MGAom1kiX3b/OzmQ2y2Bv3zk
         v1ew==
X-Forwarded-Encrypted: i=1; AL+hErGfJWiZ+hEavQjdHqM0HhzBPsY4aAIcUso6mNFtdo+/miNRLEINIlQebeOLS+pX3vWOcUlKoQ==@lists.linux.dev
X-Gm-Message-State: AB4q+uF1H4IwIhdHFVySeZB9FD/nqm1C2nXC/A+VADfvEnhzHEmcCiUR
	7Acq6+LVJ8qjZMEH3HbQbD6hHYLN+fhNRsgAJPx1nQoWGM/M7nOqbQxYg1z4nCv0BQ==
X-Gm-Gg: AZFdTZek+TRvUSBkXduGbLI55OQQFP2C8okRyaNWVgKU+bqczc1iNR2PsrqGIKd8r8q
	/aBdiJAwoLb8Ow7NpkWnddHEXxCICzYUMsxewPfWVJZy9XAGdP/Mj3wIu9IFeOI8CltaKRA3JRE
	LMwZbUyyCcxt+ETiXD++2HkvNbB1Jehn4yOZqFAu2fhb5jnzgFhIL4ble6sIALTy0qduW4I0XFo
	GXEYw+l1HUyHJAymioWvtqcWM/6lzqXO9+MOs7JBGMibWDcO2i7ZOXqLZJRB0tXgVQzVe1Joypl
	m80IIQ0Cf0DDVtw+xDo/4u+T7xJjND20EpN76jWfptAB2w03zM6ntZg9BJELLNEUZV7hbc2aJym
	m2N94KbEKcbwmjlY0fUf7NgYobAheIIK2D8upfCgSicoFM+pOUgHCRsKdJlAE2/hFDGVO6B+q3I
	d7nk4SXNtxXg8DvTlR6vEPdAyKlBWB4mOarN1brsH6LR279Egi8+BoHYQhDsmxGW0Y0TeVmPZg1
	f3aO5c+nE/h9WU/gH/bl6brhawdFc5JBtgcYYAffC5O9WXHot8Bw9797cPtkS+e5hXw5/o4e4Wi
	9wO0sK2IPn3Z0+68S8e164cEpp/7hQTJRbPhIEw/qQHJBBpilq/wBWMWhUwiqKJYUaAO9sxKkYh
	F7907mPM6HYnq3xVGI35NdnjqiPuA+YXzYMITml/WgFwf/Bvrjxx2DmnQEN/OPa8TwoSx9RQw+W
	QBPVksETp/H9phagDU7dgQg21pXKx0Z1NRCzqu0b4Pg2KVCsIxX8YJvKGdslYYnuT1r9VL9xMJ5
	cuJaxb1hn/kvFlTyuYV/OWOJzRba2R0t06fpxESBG8d8YxJ2xUzHlg3pTT/G36dTz5KvtDMUDwP
	On/V49+vl07tf9G9JqDuWakhcNhCc6uLmgXgqbBQmkFxdy+4oAcigtakNNBkbBk=
X-Received: by 2002:a05:6402:c9f0:b0:6d0:340d:307a with SMTP id 4fb4d7f45d1cf-6d2ff20bd9bmr10230944a12.17.1798467884730;
        Mon, 28 Dec 2026 06:24:44 -0800 (PST)
Received: from Desktop.tail070c67.ts.net (p54aff347.dip0.t-ipconnect.de. [84.175.243.71])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d2c935e5a7sm5725027a12.18.2026.12.28.06.24.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 06:24:43 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Steffen Klassert <steffen.klassert@secunet.com>,
	Herbert Xu <herbert@gondor.apana.org.au>
Cc: "David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	Willem de Bruijn <willemb@google.com>,
	Shuah Khan <shuah@kernel.org>,
	Cosmin Ratiu <cratiu@nvidia.com>,
	Sanghyun Park <z2ad0nam@gmail.com>,
	Antony Antony <antony@phenome.org>,
	Xin Long <lucien.xin@gmail.com>,
	netdev@vger.kernel.org,
	ipsec@lists.linux.dev,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH ipsec-next v4 0/3] xfrm: fixes for forwarded packets on the output path
Date: Mon, 28 Dec 2026 15:24:38 +0100
Message-ID: <cover.1798466594.git.julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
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

Two independent fixes for GSO packets that an IPsec gateway forwards.

Patch 1: a BEET SA drops every forwarded TCP GSO packet that takes the
ESP GSO path, with an offload device and also in software once
esp4_offload or esp6_offload is registered.

Patch 2: a GSO packet that came out of a VXLAN tunnel is segmented before
ESP when it is forwarded into a tunnel mode SA, as if it still were
encapsulated. Up to v8 [1] this was part of my net-next series "net: keep
the TCP fixed-ID flags on the header they describe"; it is moved here.

Patch 3 adds IPv4 and IPv6 cases for both to xfrm_state.sh.

The BEET bug was found while chasing GSO drops on forwarded tunnel
traffic, the other one by the hosted Sashiko AI review of the net-next
series.

Tested in QEMU (KVM, no hardware) on ipsec-next 4d12fa4df5c15, 3 runs
each: the four new cases of xfrm_state.sh fail without the series, and
all 14 cases pass with it.

The inner transport header in patch 1 comes from skb_transport_offset(),
as in transport and tunnel mode. For forwarded IPv6 with a Destination
Options or Routing header that offset is the extension header, which plain
IPv6 forwarding hands to qdisc_pkt_len_segs_init() and
skb_gso_validate_network_len() as well; that is for a core fix, outside
this series. The segmentation of a BEET packet walks the inner headers
itself and does not read this offset.

"xfrm: make the head private in xfrm_output_one()" [2] for ipsec changes
the same file; the two merge without a conflict.

I used Claude (Anthropic) to help write these patches.

[1] https://lore.kernel.org/netdev/20261218102241.3268842-1-julius@bairaktaris.de/
[2] https://lore.kernel.org/netdev/20261228142500.xfrm-cow-v1-1-julius@bairaktaris.de/

Changes in v4:
- Patch 2 is new here, from the net-next series.
- Patch 3: add the VXLAN cases; every case checks that the SA counted GSO
  packets.
- Patches 1 and 3: place the additions clear of the BEET check and the
  test case that ipsec has added since.
- New title; v3 was "xfrm: set the inner transport header in BEET mode".
v3: https://lore.kernel.org/all/cover.1797588978.git.julius@bairaktaris.de/

Changes in v3:
- Patch 1: Fixes: f1bd7d659ef0 back; forwarded BEET TCP GSO worked until
  7fb4c1967011 (Sashiko)
- Selftest: load the ESP offload module of each case before its SAs are
  added and skip with a reason when it is not available, since an SA
  takes the offload type only when it is added; print a reason when
  socat is missing; stop the listener when the sender failed; remove
  the temporary file in cleanup() (Sashiko)
v2: https://lore.kernel.org/all/cover.1797092914.git.julius@bairaktaris.de/

Changes in v2:
- target ipsec-next instead of ipsec: the bug was reproduced in QEMU
  only, not on a real setup; the Fixes: tag is gone and the message
  names f1bd7d659ef0 instead
- add the xfrm_state.sh cases (Antony Antony)
- name 7fb4c1967011 in the commit message as the commit since which
  the packets are dropped (Sashiko)
v1: https://lore.kernel.org/all/20261206230503.627379-1-julius@bairaktaris.de/

Julius Bairaktaris (3):
  xfrm: set the inner transport header in BEET mode
  xfrm: do not take a decapsulated packet for an encapsulated one
  selftests: net: xfrm_state: test TCP GSO forwarded into an SA

 net/xfrm/xfrm_output.c                    |  11 ++
 tools/testing/selftests/net/config        |   2 +
 tools/testing/selftests/net/xfrm_state.sh | 127 ++++++++++++++++++++++
 3 files changed, 140 insertions(+)


base-commit: 4d12fa4df5c15cebc587644e84b8f972874e66f1
-- 
2.53.0

