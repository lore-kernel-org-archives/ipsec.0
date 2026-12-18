Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797596326;
	b=s+LT1sT4qsepbbkKXFf0ixb1e2yfcHW7XO+WLKIeI4fugP449LJHKhcRzjD9FC185NwF
	 IF8jWGHigGWWbhOraXFVnC4Eazh+xwlzMEkqeGuU2gseLAOuXQ7YkL6ltfUdFdW2hi4/s
	 EG/JvJMuW49fFwpkoD2O4Ud/5+PCXN+Yq1y4ns6cO/66Mw8J2bc7dylzMtm00Di4XmEux
	 8B9FG7DyFE96Q7EVzRVJuO0Re/TaHnq1j/j62xE9xAlDNmOQbs0d/JRypSJ8BlLXs9gUk
	 yihiR16p3qm7uCZsR6N1ujA7ELr46RlXDQ83WlJFjutjjE8chNObnDQyqxbtJ8Z+qyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797596326;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=U6+EYPmTVUyDluwDyDWb2iyHeZ/J8A+4/5aimZaWRA8=;
	b=QYGF9buew1qKfyfai6H4GJO2LapXARgaLUcYyxcSMar/18QW1wuiuy7mfYwM8s7q8pRy
	 XhwtuTmky0nlZpDwrTPa730bkNc73HzveorxNJKn3H2eq0UeTlehuXKVIrYokY9OOIQcd
	 mjkjzJDRP723TCHqSSBOv1Kd75VES24N20/bzOA9PhMdyguxVxCtly8FH7hdl4Rh+XKaz
	 OcOE4dYC21bMqvRyUNiGl93FinUvqR4JL83dvyqzHR9nI+3dJejnBmgyWx+nOHVOsUx21
	 WvdIIsit4NZCdtw7fly4eElNVLsjQ8ONun27PbyR3cuXNK/Jpf8TxWPzKsdsoLc2loQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="PzFk2W/C";
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6FF5E606A333
	for <ipsec@lists.linux.dev>; Fri, 18 Dec 2026 12:18:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6FF5E606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PzFk2W/C
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-4a68190a2a7so1510297f8f.1
        for <ipsec@lists.linux.dev>; Fri, 18 Dec 2026 04:18:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797596325; x=1798201125; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=U6+EYPmTVUyDluwDyDWb2iyHeZ/J8A+4/5aimZaWRA8=;
        b=PzFk2W/CjzJ9Br8Rrs2Zm7n4E0xVpsx8K2174uTs1ztZpi47b6kvHIXP2uT95/UYfP
         8ae6K9Fu91LnZtA6Bhb3T6zNvawbuQgkACJeuUFm2uFTBNPbxWhz7KmMVl3a3BrgYXK1
         bHUmm5tGfIrwsd5hxSYWUkOeYz6ngm+3j/gvfbhuzsvYAgxNb37N4+CVrs4vcVpIGUT1
         N0AO/8wjaS50yVUNdM3t5D1FYqNW7b8CsNWdLs93gD04Pd4vKu3j3J1M0FQzXqq4AA6A
         bhF669SwReKznv2RzLIid2zkoDRQBrWCdq0nzZ1xOYBeQMO+RZc19BolCXKrxoK+JPJY
         lt+w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797596325; x=1798201125;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=U6+EYPmTVUyDluwDyDWb2iyHeZ/J8A+4/5aimZaWRA8=;
        b=v2Q2g4MCC9T5sX58+Yz7QtFnFOfzR6ORIzsrgQ7lOF+nvpXbGhc2WD6/8fseZeHQED
         HpuB5CFznM/YltwvBXzl392CVR3E43FERZq2GnRRJ9IArNUi1Isytzq4AQQmh0ZVeQSi
         C93dz9QlQwOLqy1n82WT1zKIM9meEH26t3k7KqamSJNlyRyjwRXsTlJIxiNKfym87A8y
         WxamlYD5SMFcXZPaX9Dl4uaNqN4f6ugtMJpZAKGjSSSSAFOdjeJJftiksCt8kfTnCPZA
         Vx46YTPhM5hh4byQ3xnCvdDnphBr6PTK6dL4Zr6DahIotDNLVjy2p4phctHTv5Yg6tHD
         t1XQ==
X-Forwarded-Encrypted: i=1; AL+hErHXoTMjRX0e0LV8yS21giSIjh8q9XAfUkXYICORB2s1pJ4nhW3P4AdUB1NOkGKPhHQkkvNEIw==@lists.linux.dev
X-Gm-Message-State: AB4q+uHPqQFy0CFhueu7mYIWKSP9tP1o76fPnTSXWIw+JwjEZOSsd4vJ
	eOtjYTu3JCioAFzPu/WRZpG0nZ+8d40w72Ou9ct7cqgRSdO1+KCxl2yo
X-Gm-Gg: AZFdTZeTQ+OsNjrkMV5H6AQtdxUg/cZf7DkYGYbev1qqQL2vPCZOf+sX/saPaZO/3+I
	KcrO9m7o5trAVxRYvpAfwCrwkLLgM1IS4zUw6b1nSlZikNbskZXQgybNdqflQIYpDaapFBRWEZV
	7NdTzQk+Zh82UTTWVYlhGebP7N1rEMrbJYKdb1OHHN4gpOIenGTIDuCQD1dV3aK61HlFYOyiFl8
	fIloUFieZ8TRPjd3kyiFj0qPy6lWHxbdfTNYu1+QJnTqkfP8KbQ0jwwjWIoPYlI5IUh8dgm7jE1
	u/ld6TjJXlEiX7pkaejl4CQC2hLtfvtHE78JwkTQPdfZ2vHykCbeRwvZc1EyIjCnFSQh//EeNfJ
	szTHXG18I1IjuesX2WE7QbJizU69mAM4V3s+cJ0PrWpXG2ZjrwOmJik67AsiQg4QcKOacVpg+ip
	p6myf0cF35sCtjo5aiRZhsyjRUB67wjsd7o7pwWQSILuxpUNLW/gYOEALzf6OOUSeWBoJG97Q0I
	ScZQWRbUGGQOtXBuT2wxLyZOOEr7yL2rl8+zsmw3qDx23x2sm6v1YvdFuMUT9y3n7vRsDI9dMgQ
	KiVUEc1rQw5a2X5pvR5hzUfyrH+TFxvH21avQwX7relnMWq0DDbdgT/BUqJTMG8=
X-Received: by 2002:a5d:5f88:0:b0:4e4:93e9:6bbe with SMTP id ffacd0b85a97d-4ec2001aa02mr10115353f8f.33.1797596324635;
        Fri, 18 Dec 2026 04:18:44 -0800 (PST)
Received: from fedora ([5.131.7.59])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5ccbf3b0sm19502399f8f.58.2026.12.18.04.18.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 04:18:44 -0800 (PST)
From: Petr Vaganov <petrvaganoff@gmail.com>
To: Steffen Klassert <steffen.klassert@secunet.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	ipsec@lists.linux.dev,
	netdev@vger.kernel.org
Cc: Petr Vaganov <petrvaganoff@gmail.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Christian Hopps <chopps@labn.net>,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH net] xfrm: reject IPTFS SA creation when xfrm_iptfs module is unavailable
Date: Fri, 18 Dec 2026 19:18:33 +0700
Message-ID: <20261218121834.157491-1-petrvaganoff@gmail.com>
X-Mailer: git-send-email 2.56.1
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

__xfrm_init_state() silently succeeds when XFRM_MODE_IPTFS is requested
but the xfrm_iptfs module cannot be loaded, leaving x->mode_cbs as NULL.
Subsequently, xfrm_state_mtu() triggers WARN_ON_ONCE(1) in its default
branch when processing an IPTFS SA during bundle creation:

  WARNING: CPU: 0 PID: 61268 at net/xfrm/xfrm_state.c:3362 xfrm_state_mtu+0x513/0x6d0
  Call Trace:
   xfrm_init_pmtu net/xfrm/xfrm_policy.c:4018 [inline]
   xfrm_bundle_create net/xfrm/xfrm_policy.c:2785 [inline]
   xfrm_resolve_and_create_bundle+0x4e59/0x5e20
   xfrm_bundle_lookup net/xfrm/xfrm_policy.c:3114 [inline]
   xfrm_lookup_with_ifid+0xe78/0x4820
   xfrm_lookup net/xfrm/xfrm_policy.c:3344 [inline]
   xfrm_lookup_route+0x63/0x350
   ip_route_output_flow+0x239/0x2e0
   udp_sendmsg+0x2557/0x30a0

Return -EPROTONOSUPPORT early in __xfrm_init_state() to prevent creating
an SA in an inconsistent state.

Found by fuzzing with Syzkaller.

Fixes: 7ac64f4598b4 ("xfrm: add mode_cbs module functionality")
Cc: stable@vger.kernel.org
Signed-off-by: Petr Vaganov <petrvaganoff@gmail.com>
---
 net/xfrm/xfrm_state.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/net/xfrm/xfrm_state.c b/net/xfrm/xfrm_state.c
index d7b00be32203..4f015d413417 100644
--- a/net/xfrm/xfrm_state.c
+++ b/net/xfrm/xfrm_state.c
@@ -3467,6 +3467,9 @@ int __xfrm_init_state(struct xfrm_state *x, struct netlink_ext_ack *extack)
 		module_put(x->mode_cbs->owner);
 		if (err && !x->mode_data)
 			x->mode_cbs = NULL;
+	} else if (x->props.mode == XFRM_MODE_IPTFS) {
+		NL_SET_ERR_MSG(extack, "IPTFS mode requires xfrm_iptfs module");
+		err = -EPROTONOSUPPORT;
 	}
 error:
 	return err;
-- 
2.56.1

